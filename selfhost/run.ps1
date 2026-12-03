# Собирает selfhost/korc.kor настоящим korc'ом и проверяет его на тестах:
# каждый тест компилируется нашим компилятором в C (затем clang) и эталонным
# korc; вывод программ сравнивается побайтно.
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

Write-Host 'Сборка selfhost/korc.kor настоящим korc...'
& $korc compile (Join-Path $selfhost 'korc.kor') 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'не удалось собрать korc.kor' }
$self = Join-Path $selfhost 'korc.exe'
if (-not (Test-Path $self)) { throw 'korc.exe не появился' }

$failed = 0
$total = 0
foreach ($test in Get-ChildItem (Join-Path $selfhost 'tests') -Filter *.kor | Sort-Object Name) {
    $name = $test.BaseName
    $total = $total + 1
    $c = Join-Path $out "$name.c"
    $exe = Join-Path $out "$name.selfhost.exe"
    $selfOut = Join-Path $out "$name.selfhost.txt"
    $refOut = Join-Path $out "$name.ref.txt"

    & $self $test.FullName $c 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "FAIL $name — компилятор selfhost"
        $failed = $failed + 1
        continue
    }
    & $clang -Wno-parentheses-equality $c -o $exe 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "FAIL $name — clang"
        $failed = $failed + 1
        continue
    }

    & $korc compile $test.FullName 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "FAIL $name — эталонный korc"
        $failed = $failed + 1
        continue
    }
    $refExe = Join-Path $test.DirectoryName "$name.exe"

    Remove-Item $selfOut, $refOut -ErrorAction SilentlyContinue
    $p1 = Start-Process -FilePath $exe -NoNewWindow -Wait -PassThru -RedirectStandardOutput $selfOut
    $p2 = Start-Process -FilePath $refExe -NoNewWindow -Wait -PassThru -RedirectStandardOutput $refOut

    # Сравниваем текст с нормализованными переводами строк: printf на Windows
    # может писать CRLF, korc — LF, на смысл вывода это не влияет.
    $a = [System.Text.Encoding]::UTF8.GetString([System.IO.File]::ReadAllBytes($selfOut)).Replace("`r`n", "`n")
    $b = [System.Text.Encoding]::UTF8.GetString([System.IO.File]::ReadAllBytes($refOut)).Replace("`r`n", "`n")
    $same = ($a -ceq $b)
    if ($same) {
        Write-Host "ok   $name ($($a.Length) символов вывода)"
    } else {
        Write-Host "FAIL $name — вывод отличается"
        $failed = $failed + 1
    }
}

if ($failed -gt 0) {
    Write-Host "Провалено: $failed из $total"
    exit 1
}
Write-Host "Все тесты selfhost прошли: $total"
