# KOR vs C++ vs Rust: сортировка текстового файла (lines).
#
#   powershell -ExecutionPolicy Bypass -File bench\tools\run.ps1
#   powershell -ExecutionPolicy Bypass -File bench\tools\run.ps1 -Lines 5000000 -Runs 3
#
# Каждая программа делает одно и то же: читает файл построчно, сортирует
# строки (лексикографически), пишет результат, печатает число строк и время.
# Выводы сверяются побайтно (SHA-256).

param([int]$Lines = 2000000, [int]$Runs = 3)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$dir = $PSScriptRoot
$korc = Join-Path $root "target\release\korc.exe"
$clang = "C:\Program Files\LLVM\bin\clang.exe"
$clangpp = "C:\Program Files\LLVM\bin\clang++.exe"
$inputFile = Join-Path $dir "numbers.txt"

if (-not (Test-Path $inputFile)) {
    & $clangpp -O3 -std=c++17 (Join-Path $dir "gen.cpp") -o (Join-Path $dir "gen.exe")
    & (Join-Path $dir "gen.exe") $Lines $inputFile
}

& $clangpp -O3 -march=native -std=c++17 (Join-Path $dir "sort.cpp") -o (Join-Path $dir "sort_cpp.exe")
rustc -C opt-level=3 -C target-cpu=native (Join-Path $dir "sort.rs") -o (Join-Path $dir "sort_rs.exe")
& $korc build (Join-Path $dir "sort.kor") | Out-Null
& $clang -O3 -march=native -Wno-override-module (Join-Path $dir "sort.ll") -o (Join-Path $dir "sort_kor.exe") -lws2_32

function Measure-One {
    param([string]$Exe, [string]$Out)
    $best = $null
    for ($i = 0; $i -lt $Runs; $i += 1) {
        $line = & $Exe $inputFile $Out
        if ($LASTEXITCODE -ne 0) { throw "$Exe exited with $LASTEXITCODE" }
        $match = [regex]::Match($line, "time\s*(\d+)\s*us")
        if (-not $match.Success) { throw "${Exe}: unexpected output: $line" }
        $us = [int]$match.Groups[1].Value
        if ($null -eq $best -or $us -lt $best) { $best = $us }
    }
    return $best
}

$k = Measure-One (Join-Path $dir "sort_kor.exe") (Join-Path $dir "out_kor.txt")
$c = Measure-One (Join-Path $dir "sort_cpp.exe") (Join-Path $dir "out_cpp.txt")
$r = Measure-One (Join-Path $dir "sort_rs.exe") (Join-Path $dir "out_rs.txt")

$hk = (Get-FileHash (Join-Path $dir "out_kor.txt") -Algorithm SHA256).Hash
$hc = (Get-FileHash (Join-Path $dir "out_cpp.txt") -Algorithm SHA256).Hash
$hr = (Get-FileHash (Join-Path $dir "out_rs.txt") -Algorithm SHA256).Hash
$same = ($hk -eq $hc) -and ($hk -eq $hr)

Write-Host ""
Write-Host ("вход: {0:N0} строк, {1:N1} МБ" -f $Lines, ((Get-Item $inputFile).Length / 1MB))
Write-Host ("{0,-6} {1,10} {2,9} {3,9}" -f "sort", "KOR us", "C++ us", "Rust us")
Write-Host ("{0,-6} {1,10} {2,9} {3,9}  KOR/C++ x{4:N2}, KOR/Rust x{5:N2}" -f `
    "lines", $k, $c, $r, ($c / $k), ($r / $k))
Write-Host ("вывод совпадает: {0}" -f $(if ($same) { "да" } else { "НЕТ: $hk / $hc / $hr" }))
