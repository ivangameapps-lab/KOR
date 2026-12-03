# Пересобирает src/netsock.windows.ll из tools/netsock.c.
#
# Сеть в KOR встроена в компилятор как LLVM IR: korc не компилирует C во время
# работы. Сейчас генерируется вариант под Windows (Winsock2); для Linux
# используется заглушка в runtime.rs.
#
# Запуск: powershell -ExecutionPolicy Bypass -File tools\gen-netsock.ps1

param(
    [string]$Clang = ""
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$source = Join-Path $PSScriptRoot "netsock.c"
$output = Join-Path $root "src\netsock.windows.ll"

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
    throw "Не найден clang. Установи LLVM или передай путь: gen-netsock.ps1 -Clang C:\path\clang.exe"
}

$temp = Join-Path $env:TEMP ("kor-netsock-" + [guid]::NewGuid().ToString("N") + ".ll")
& $Clang --target=x86_64-pc-windows-msvc -S -emit-llvm -O2 -fno-stack-protector -o $temp $source
if ($LASTEXITCODE -ne 0) {
    throw "clang завершился с кодом $LASTEXITCODE"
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

$lines = Get-Content $temp | Where-Object {
    $line = $_.TrimStart()
    $drop = $false
    foreach ($prefix in $skip) {
        if ($line.StartsWith($prefix)) { $drop = $true; break }
    }
    if ($line.StartsWith("!")) { $drop = $true }
    # intrinsic-функции уже объявлены модулем контейнеров
    # Все внешние объявления уже есть в рантайме KOR; повторные объявления
    # с другими атрибутами LLVM считает переопределением функции.
    if ($line.StartsWith("declare ")) { $drop = $true }
    -not $drop
} | ForEach-Object {
    $_ -replace ',\s*![\w.]+\s*!\d+', '' -replace '\s+![\w.]+\s*!\d+', '' -replace ' #\d+', ''
}

$lines = $lines | ForEach-Object { $_ -replace '@\.str', '@.kor.netsock.str' }
$lines = $lines | ForEach-Object { $_ -replace '\?\?_C@', 'kor_netsock_' }

$header = @(
    "; ===== Сеть KOR: TCP-клиент (Windows, Winsock2) =====",
    "; Сгенерировано из tools/netsock.c командой tools/gen-netsock.ps1.",
    "; Править нужно netsock.c, а этот файл — пересобрать.",
    ""
)

[System.IO.File]::WriteAllText(
    $output,
    (($header + $lines) -join "`n") + "`n",
    (New-Object System.Text.UTF8Encoding($false)))
Remove-Item $temp -ErrorAction SilentlyContinue

Write-Host "IR: $output ($((Get-Item $output).Length) байт)"
$symbols = Select-String -Path $output -Pattern "^define .*@(kor_[a-z_]+)\(" | ForEach-Object {
    [regex]::Match($_.Line, "@(kor_[a-z_]+)\(").Groups[1].Value
}
Write-Host ("Функции: " + (($symbols | Sort-Object -Unique) -join ", "))

& (Join-Path $PSScriptRoot "normalize-ir.ps1") -Paths $output
