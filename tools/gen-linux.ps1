# Собирает Linux-часть рантайма: сеть (BSD-сокеты) и потоки (pthreads).
#
# Оба файла компилируются без заголовков, поэтому IR можно собрать и на
# Windows: clang генерирует код под x86_64-unknown-linux-gnu, а запускать
# его нужно уже на Linux.
#
# Запуск: powershell -ExecutionPolicy Bypass -File tools\gen-linux.ps1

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
    throw "Не найден clang. Установи LLVM или передай путь: gen-linux.ps1 -Clang C:\path\clang.exe"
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

function Build-Blob($source, $output) {
    $temp = Join-Path $env:TEMP ("kor-linux-" + [guid]::NewGuid().ToString("N") + ".ll")
    & $Clang --target=x86_64-unknown-linux-gnu -S -emit-llvm -O2 -ffreestanding -fno-builtin -fno-stack-protector -o $temp $source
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

    # Имена строковых констант делаем уникальными: в один модуль KOR попадает
    # несколько таких блобов, и глобальные имена .str совпадают.
    $blob = [System.IO.Path]::GetFileNameWithoutExtension($source)
    $lines = $lines | ForEach-Object { $_ -replace '@\.str', ("@.kor." + $blob + ".str") }

    $header = @(
        "; ===== Linux-рантайм KOR =====",
        ("; Сгенерировано из " + (Split-Path -Leaf $source) + " командой tools/gen-linux.ps1."),
        "; Править нужно исходник на C, а этот файл — пересобрать.",
        ""
    )

    [System.IO.File]::WriteAllText(
        $output,
        (($header + $lines) -join "`n") + "`n",
        (New-Object System.Text.UTF8Encoding($false)))
    Remove-Item $temp -ErrorAction SilentlyContinue

    Write-Host "IR: $output ($((Get-Item $output).Length) байт)"
}

Build-Blob (Join-Path $PSScriptRoot "netsock_linux.c") (Join-Path $root "src\netsock.linux.ll")
Build-Blob (Join-Path $PSScriptRoot "threads_linux.c") (Join-Path $root "src\threads.linux.ll")

& (Join-Path $PSScriptRoot "normalize-ir.ps1") -Paths @((Join-Path $root "src\netsock.linux.ll"), (Join-Path $root "src\threads.linux.ll"))
