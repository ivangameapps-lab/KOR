# Собирает selfhost/korc.kor настоящим korc'ом и проверяет его на тестах.
#
#   поколение 1 — korc.kor, собранный настоящим korc (Rust);
#   поколение 2 — korc.kor, собранный самим собой (C -> clang).
#
# Каждый тест компилируется обоими поколениями и настоящим korc; вывод
# сравнивается (переводы строк нормализуются: printf на Windows может писать
# CRLF, korc — LF).
$ErrorActionPreference = 'Stop'
$selfhost = $PSScriptRoot
$root = Split-Path -Parent $selfhost

$korc = Join-Path $root 'target\release\korc.exe'
if (-not (Test-Path $korc)) {
    Write-Host 'Сборка korc...'
    Push-Location $root
    cargo build --release
    Pop-Location
}

$clang = 'C:\Program Files\LLVM\bin\clang.exe'
if (-not (Test-Path $clang)) {
    $found = Get-Command clang -ErrorAction SilentlyContinue
    if (-not $found) { throw 'clang не найден (нужен LLVM)' }
    $clang = $found.Source
}

$out = Join-Path $selfhost 'out'
New-Item -ItemType Directory -Force $out | Out-Null

function Build-Compiler {
    param([string]$Source, [string]$CFile, [string]$Exe)
    & $Source $CFile 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "не удалось скомпилировать $Source" }
    & $clang -O3 -Wno-parentheses-equality $CFile -o $Exe 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "clang не собрал $CFile" }
}

Write-Host 'Сборка поколения 1 (korc.kor настоящим korc)...'
& $korc compile (Join-Path $selfhost 'korc.kor') 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'не удалось собрать korc.kor' }
$gen1 = Join-Path $selfhost 'korc.exe'
if (-not (Test-Path $gen1)) { throw 'korc.exe не появился' }

Write-Host 'Сборка поколения 2 (korc.kor сам собой)...'
$gen2c = Join-Path $out 'korc_gen2.c'
$gen2 = Join-Path $out 'korc_gen2.exe'
& $gen1 (Join-Path $selfhost 'korc.kor') $gen2c 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'поколение 1 не скомпилировало korc.kor' }
& $clang -O3 -Wno-parentheses-equality $gen2c -o $gen2 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'clang не собрал поколение 2' }

function Get-Output {
    param([string]$Exe, [string]$Path, [string]$CFile, [string]$TxtFile)
    & $Exe $Path $CFile 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) { return $null }
    $exe = [System.IO.Path]::ChangeExtension($CFile, '.exe')
    & $clang -O3 -Wno-parentheses-equality $CFile -o $exe 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) { return $null }
    Remove-Item $TxtFile -ErrorAction SilentlyContinue
    $p = Start-Process -FilePath $exe -NoNewWindow -Wait -PassThru -RedirectStandardOutput $TxtFile
    $text = [System.Text.Encoding]::UTF8.GetString([System.IO.File]::ReadAllBytes($TxtFile))
    return $text.Replace("`r`n", "`n")
}

$failed = 0
$total = 0
foreach ($test in Get-ChildItem (Join-Path $selfhost 'tests') -Filter *.kor | Sort-Object Name) {
    $name = $test.BaseName
    $total = $total + 1

    # эталон: настоящий korc
    & $korc compile $test.FullName 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "FAIL $name — эталонный korc"
        $failed = $failed + 1
        continue
    }
    $refExe = Join-Path $test.DirectoryName "$name.exe"
    $refTxt = Join-Path $out "$name.ref.txt"
    Remove-Item $refTxt -ErrorAction SilentlyContinue
    Start-Process -FilePath $refExe -NoNewWindow -Wait -RedirectStandardOutput $refTxt | Out-Null
    $reference = [System.Text.Encoding]::UTF8.GetString([System.IO.File]::ReadAllBytes($refTxt)).Replace("`r`n", "`n")

    $first = Get-Output $gen1 $test.FullName (Join-Path $out "$name.gen1.c") (Join-Path $out "$name.gen1.txt")
    $second = Get-Output $gen2 $test.FullName (Join-Path $out "$name.gen2.c") (Join-Path $out "$name.gen2.txt")

    if ($null -eq $first -or $null -eq $second) {
        Write-Host "FAIL $name — компилятор"
        $failed = $failed + 1
        continue
    }
    if ($first -cne $reference) {
        Write-Host "FAIL $name — поколение 1 отличается от korc"
        $failed = $failed + 1
        continue
    }
    if ($second -cne $reference) {
        Write-Host "FAIL $name — поколение 2 отличается от korc"
        $failed = $failed + 1
        continue
    }
    Write-Host "ok   $name (поколения 1 и 2, $($first.Length) символов)"
}

if ($failed -gt 0) {
    Write-Host "Провалено: $failed из $total"
    exit 1
}
Write-Host "Все тесты selfhost прошли: $total (два поколения)"
