# Собирает subprocess-рантайм KOR под Windows и Linux.
#
# Запуск: powershell -ExecutionPolicy Bypass -File tools\gen-subprocess.ps1

param(
    [string]$Clang = ""
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot

if (-not $Clang) {
    $candidates = @(
        "C:\Program Files\LLVM\bin\clang.exe",
        "C:\Program Files (x86)\LLVM\bin\clang.exe"
    )
    $Clang = (Get-Command clang -ErrorAction SilentlyContinue | Select-Object -First 1).Source
    if (-not $Clang) {
        $Clang = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1
    }
}
if (-not $Clang) {
    throw "Не найден clang. Установи LLVM или передай путь: gen-subprocess.ps1 -Clang C:\path\clang.exe"
}

$skip = @(
    "target datalayout",
    "target triple",
    "source_filename",
    "!llvm.module.flags",
    "!llvm.ident",
    "; ModuleID",
    "attributes #"
)

function Build-Blob($source, $output, $triple) {
    $temp = Join-Path $env:TEMP ("kor-subprocess-" + [guid]::NewGuid().ToString("N") + ".ll")
    & $Clang --target=$triple -S -emit-llvm -O2 -ffreestanding -fno-builtin -fno-stack-protector -o $temp $source
    if ($LASTEXITCODE -ne 0) {
        throw "clang завершился с кодом $LASTEXITCODE для $source"
    }

    $lines = Get-Content $temp | Where-Object {
        $line = $_.TrimStart()
        $drop = $false
        foreach ($prefix in $skip) {
            if ($line.StartsWith($prefix)) { $drop = $true; break }
        }
        if ($line.StartsWith("!")) { $drop = $true }
        if ($line.StartsWith("declare ")) { $drop = $true }
        -not $drop
    } | ForEach-Object {
        $_ -replace ',\s*![\w.]+\s*!\d+', '' -replace '\s+![\w.]+\s*!\d+', '' -replace ' #\d+', ''
    }

    # Имена строковых констант уникальны для каждого блоба.
    $blob = [System.IO.Path]::GetFileNameWithoutExtension($source)
    $lines = $lines | ForEach-Object { $_ -replace '@\.str', ("@.kor." + $blob + ".str") }
    $lines = $lines | ForEach-Object { $_ -replace '\?\?_C@', ("kor_" + $blob + "_") }
    # uwtable обязателен: longjmp из try/except разматывает стек через
    # RtlUnwindEx, которому нужен .pdata у каждого кадра.
    $lines = $lines | ForEach-Object { $_ -replace '^(define .*?) \{$', '$1 uwtable {' }

    [System.IO.File]::WriteAllText(
        $output,
        (((@(
            "; ===== Subprocess KOR =====",
            ("; Сгенерировано из " + (Split-Path -Leaf $source) + " командой tools/gen-subprocess.ps1."),
            ""
        )) + $lines) -join "`n") + "`n",
        (New-Object System.Text.UTF8Encoding($false)))
    Remove-Item $temp -ErrorAction SilentlyContinue
    Write-Host "IR: $output ($((Get-Item $output).Length) байт)"
}

Build-Blob (Join-Path $PSScriptRoot "subprocess_windows.c") (Join-Path $root "src\subprocess.windows.ll") "x86_64-pc-windows-msvc"
Build-Blob (Join-Path $PSScriptRoot "subprocess_linux.c") (Join-Path $root "src\subprocess.linux.ll") "x86_64-unknown-linux-gnu"

& (Join-Path $PSScriptRoot "normalize-ir.ps1") -Paths @((Join-Path $root "src\subprocess.windows.ll"), (Join-Path $root "src\subprocess.linux.ll"))
