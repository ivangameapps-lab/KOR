# Пересобирает src/containers.ll из tools/containers.c.
#
# Встроенный рантайм контейнеров — это готовый LLVM IR, а не C: korc не умеет
# компилировать C, и ему не нужен компилятор C во время работы. Поэтому исходник
# контейнеров лежит рядом для правок, а в компилятор попадает сгенерированный IR.
#
# Запуск: powershell -ExecutionPolicy Bypass -File tools\gen-containers.ps1

param(
    [string]$Clang = "",
    # IR генерируется один раз в нейтральной тройке: containers.c не включает
    # заголовков и не зовёт вариативных функций, поэтому один и тот же модуль
    # годится и для Windows, и для Linux — тройку всё равно задаёт korc.
    [string]$Triple = "x86_64-unknown-linux-gnu"
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$source = Join-Path $PSScriptRoot "containers.c"
$output = Join-Path $root "src\containers.ll"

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
if (-not $Clang -or -not (Test-Path $Clang)) {
    throw "Не найден clang. Установи LLVM или передай путь: gen-containers.ps1 -Clang C:\path\clang.exe"
}

$temp = Join-Path $env:TEMP ("kor-containers-" + [guid]::NewGuid().ToString("N") + ".ll")
& $Clang --target=$Triple -S -emit-llvm -O2 -ffreestanding -fno-builtin -fno-stack-protector -o $temp $source
if ($LASTEXITCODE -ne 0) {
    throw "clang завершился с кодом $LASTEXITCODE"
}

# Убираем из модуля то, что задаёт korc: тройку, layout и флаги модуля.
$skip = @(
    "target datalayout",
    "target triple",
    "source_filename",
    "!llvm.module.flags",
    "!llvm.ident",
    "; ModuleID"
)
$lines = Get-Content $temp | Where-Object {
    $line = $_.TrimStart()
    $drop = $false
    foreach ($prefix in $skip) {
        if ($line.StartsWith($prefix)) { $drop = $true; break }
    }
    # Метаданные TBAA нужны только оптимизатору при генерации этого файла:
    # в общем модуле программы они не нужны и мешали бы (метаданные обязаны
    # идти в конце файла, а после контейнеров korc дописывает свои функции).
    if ($line.StartsWith("!")) { $drop = $true }
    # Объявления libc-функций выкидываем: они уже есть в KOR-рантайме, а
    # повторное объявление с другими атрибутами LLVM считает переопределением.
    # Объявления intrinsic-функций llvm.* оставляем — их больше нигде нет.
    if ($line.StartsWith("declare ") -and -not $line.Contains("@llvm.")) { $drop = $true }
    -not $drop
} | ForEach-Object {
    $_ -replace ',\s*![\w.]+\s*!\d+', '' -replace '\s+![\w.]+\s*!\d+', ''
}

$lines = $lines | ForEach-Object { $_ -replace '@\.str', '@.kor.containers.str' }
$lines = $lines | ForEach-Object { $_ -replace '\?\?_C@', 'kor_containers_' }
# uwtable обязателен на Windows: longjmp (try/except) разматывает стек через
# RtlUnwindEx, а тот требует .pdata для каждого кадра в цепочке. Без uwtable
# clang не пишет .pdata, и программа падает в момент ошибки внутри try.
$lines = $lines | ForEach-Object { $_ -replace '^(define .*?) \{$', '$1 uwtable {' }

$header = @(
    "; ===== Рантайм контейнеров KOR: list<T> и dict<T> =====",
    "; Сгенерировано из tools/containers.c командой tools/gen-containers.ps1.",
    "; Править нужно containers.c, а этот файл — пересобрать.",
    ""
)
# Без BOM: этот файл встраивается в компилятор через include_str! и попадает
# в начало модуля LLVM — метка порядка байтов сломала бы разбор IR.
[System.IO.File]::WriteAllText(
    $output,
    (($header + $lines) -join "`n") + "`n",
    (New-Object System.Text.UTF8Encoding($false)))
Remove-Item $temp -ErrorAction SilentlyContinue

$bytes = (Get-Item $output).Length
Write-Host "IR: $output ($bytes байт)"
$symbols = Select-String -Path $output -Pattern "^define .*@(kor_[a-z_]+)\(" | ForEach-Object {
    [regex]::Match($_.Line, "@(kor_[a-z_]+)\(").Groups[1].Value
}
Write-Host ("Функции: " + (($symbols | Sort-Object -Unique) -join ", "))

& (Join-Path $PSScriptRoot "normalize-ir.ps1") -Paths $output
