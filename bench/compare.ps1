# Сравнение KOR, C++ и Rust на одних и тех же задачах.
#
# Каждый тест получает одинаковые <тест> <размер>; третья колонка вывода —
# контрольная сумма. Она обязана совпасть у всех трёх языков (по модулю 2^64:
# KOR печатает num как знаковый i64, Rust считает в u64). Скрипт печатает
# markdown-таблицу и падает с кодом 1, если суммы разошлись.
#
#   pwsh bench/compare.ps1 -Quick            # быстрые размеры (для CI)
#   pwsh bench/compare.ps1 -Runs 5           # полные размеры
#   pwsh bench/compare.ps1 -Tasks sum,primes # только выбранные
#   pwsh bench/compare.ps1 -Quick -OutFile bench/COMPARISON.md

param(
    [string[]]$Tasks = @(),
    [int]$Runs = 3,
    [switch]$Quick,
    [string]$OutFile = ""
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$bench = Join-Path $root "bench"
$out = Join-Path $bench "compare_out"
New-Item -ItemType Directory -Force $out | Out-Null

$quickSizes = [ordered]@{
    "sum"        = 2000000
    "fib_iter"   = 200000
    "primes"     = 20000
    "collatz"    = 2000
    "matmul"     = 25
    "sort_num"   = 20000
    "dict"       = 20000
    "concat"     = 20000
    "to_str"     = 20000
    "parse"      = 20000
    "sieve"      = 100000
    "builder"    = 20000
}

$fullSizes = [ordered]@{
    "sum"          = 100000000
    "sum_sq"       = 5000000
    "collatz"      = 20000
    "fact"         = 200000
    "fib_iter"     = 3000000
    "primes"       = 300000
    "gcd"          = 500000
    "nested"       = 2000
    "nested3"      = 100
    "prng"         = 10000000
    "popcount"     = 1000000
    "revbits"      = 300000
    "isqrt"        = 200000
    "digit_sum"    = 2000000
    "mod_chain"    = 10000000
    "harmonic"     = 10000000
    "float_mul"    = 10000000
    "sqrt_sum"     = 10000000
    "concat"       = 1000000
    "join"         = 50000
    "split"        = 2000
    "lower"        = 200000
    "slice"        = 1000000
    "trim"         = 200000
    "find"         = 200000
    "replace"      = 2000
    "to_str"       = 300000
    "parse"        = 300000
    "strcmp"       = 5000000
    "repeat"       = 200000
    "list_append"  = 2000000
    "list_pop"     = 2000000
    "insert_front" = 10000
    "remove_front" = 10000
    "index_sum"    = 2000000
    "sort_num"     = 200000
    "sort_sorted"  = 1000000
    "reverse"      = 200000
    "dict"         = 200000
    "dict_remove"  = 100000
    "dict_keys"    = 100000
    "dict_str"     = 100000
    "json"         = 100000
    "recursion"    = 5000
    "fib_rec"      = 30
    "matmul"       = 150
    "file"         = 1000
    "sieve"        = 1000000
    "bst"          = 20000
    "builder"      = 100000
}

$sizes = if ($Quick) { $quickSizes } else { $fullSizes }
if ($Tasks.Count -gt 0) {
    $selected = @($Tasks)
} else {
    $selected = @($sizes.Keys)
}

# --- сборка трёх исполняемых файлов -------------------------------------

$korc = Join-Path $root "target/release/korc.exe"
if (-not (Test-Path $korc)) { $korc = Join-Path $root "target/release/korc" }
if (-not (Test-Path $korc)) {
    Push-Location $root
    cargo build --release
    Pop-Location
}

$clang = "clang++"
$clangCmd = Get-Command clang++ -ErrorAction SilentlyContinue
if (-not $clangCmd) {
    $candidates = @("C:\Program Files\LLVM\bin\clang++.exe", "/usr/bin/clang++", "/usr/local/bin/clang++")
    foreach ($candidate in $candidates) {
        if (Test-Path $candidate) { $clang = $candidate; break }
    }
} else {
    $clang = $clangCmd.Source
}
$rustcCmd = Get-Command rustc -ErrorAction SilentlyContinue
if (-not $rustcCmd) { throw "не найден rustc" }

Write-Host "Сборка KOR, C++, Rust..."
Push-Location $root
& $korc compile (Join-Path $bench "bench4.kor") 2>&1 | Out-Null
$buildCode = $LASTEXITCODE
Pop-Location
if ($buildCode -ne 0) { throw "не собрался bench4.kor" }
Copy-Item (Join-Path $bench "bench4.exe") (Join-Path $out "bench4_kor.exe") -Force

$cxxFlags = @("-O3", "-std=c++17")
if ($env:OS -eq "Windows_NT") {
    # MSVC STL из VS 2026 требует Clang 22+, старые clang иначе не собирают C++.
    $cxxFlags += "-D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH"
}
& $clang @cxxFlags (Join-Path $bench "bench4.cpp") -o (Join-Path $out "bench4_cpp.exe") 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { throw "не собрался bench4.cpp" }

& $rustcCmd.Source -O --edition 2021 (Join-Path $bench "bench4.rs") -o (Join-Path $out "bench4_rs.exe") 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { throw "не собрался bench4.rs" }

$exes = @{
    "KOR"  = (Join-Path $out "bench4_kor.exe")
    "C++"  = (Join-Path $out "bench4_cpp.exe")
    "Rust" = (Join-Path $out "bench4_rs.exe")
}

function Measure-Task {
    param([string]$Exe, [string]$Name, [long]$Limit)
    $best = $null
    $sum = $null
    for ($i = 0; $i -lt $Runs; $i += 1) {
        $line = & $Exe $Name $Limit 2>$null
        if ($LASTEXITCODE -ne 0 -or -not $line) { return $null }
        $parts = $line -split "`t"
        if ($parts.Count -lt 3) { return $null }
        $us = [long]$parts[1].Trim()
        $sum = $parts[2].Trim()
        if ($null -eq $best -or $us -lt $best) { $best = $us }
    }
    return [pscustomobject]@{ Us = $best; Sum = $sum }
}

function Same-Sum {
    param([string]$A, [string]$B)
    if ([string]::IsNullOrEmpty($A) -or [string]::IsNullOrEmpty($B)) { return $false }
    if ($A -eq $B) { return $true }
    try {
        $mod = [System.Numerics.BigInteger]::Parse("18446744073709551616")
        $x = [System.Numerics.BigInteger]::Parse($A)
        $y = [System.Numerics.BigInteger]::Parse($B)
        return (((($x - $y) % $mod) + $mod) % $mod) -eq 0
    } catch { return $false }
}

# --- прогон --------------------------------------------------------------

$lines = New-Object System.Collections.Generic.List[string]
$lines.Add("| задача | размер | KOR, мкс | C++, мкс | Rust, мкс | KOR/C++ | KOR/Rust | сумма |")
$lines.Add("|---|---:|---:|---:|---:|---:|---:|---|")

$mismatches = 0
$ratiosCpp = @()
$ratiosRust = @()

foreach ($name in $selected) {
    if (-not $sizes.Contains($name)) { continue }
    $limit = [long]$sizes[$name]
    $k = Measure-Task $exes["KOR"] $name $limit
    $c = Measure-Task $exes["C++"] $name $limit
    $r = Measure-Task $exes["Rust"] $name $limit
    if ($null -eq $k -or $null -eq $c -or $null -eq $r) {
        $lines.Add("| $name | $limit | ошибка | | | | | |")
        $mismatches += 1
        continue
    }
    $ok = (Same-Sum $k.Sum $c.Sum) -and (Same-Sum $k.Sum $r.Sum)
    if (-not $ok) { $mismatches += 1 }
    $rc = if ($c.Us -gt 0) { [double]$c.Us / [double]$k.Us } else { 0 }
    $rr = if ($r.Us -gt 0) { [double]$r.Us / [double]$k.Us } else { 0 }
    $ratiosCpp += $rc
    $ratiosRust += $rr
    $mark = if ($ok) { "совпала" } else { "РАСХОЖДЕНИЕ" }
    $lines.Add(("| {0} | {1} | {2} | {3} | {4} | x{5:N2} | x{6:N2} | {7} |" -f `
        $name, $limit, $k.Us, $c.Us, $r.Us, $rc, $rr, $mark))
    Write-Host ("{0,-12} KOR {1,9} us  C++ {2,9} us  Rust {3,9} us  {4}" -f $name, $k.Us, $c.Us, $r.Us, $mark)
}

$medianCpp = 0.0
$medianRust = 0.0
if ($ratiosCpp.Count -gt 0) {
    $medianCpp = ($ratiosCpp | Sort-Object)[[int]($ratiosCpp.Count / 2)]
    $medianRust = ($ratiosRust | Sort-Object)[[int]($ratiosRust.Count / 2)]
    $lines.Add("")
    $lines.Add(("Медиана KOR/C++: x{0:N2}; KOR/Rust: x{1:N2}. Нужен clang и rustc." -f $medianCpp, $medianRust))
}

$header = @(
    "# Сравнение KOR, C++ и Rust",
    "",
    ("Дата: {0}; {1}; повторов на тест: {2}; размеры: {3}." -f (Get-Date -Format "yyyy-MM-dd HH:mm"), [System.Environment]::OSVersion.VersionString, $Runs, $(if ($Quick) { "быстрые" } else { "полные" })),
    "",
    "Контрольная сумма сверяется по модулю 2^64: KOR печатает `num` как знаковый i64, Rust считает в u64.",
    ""
)
$all = @($header) + $lines
if ($OutFile -ne "") {
    $target = if ([System.IO.Path]::IsPathRooted($OutFile)) { $OutFile } else { Join-Path (Get-Location) $OutFile }
    [System.IO.File]::WriteAllText($target, (($all -join "`n") + "`n"), (New-Object System.Text.UTF8Encoding($false)))
    Write-Host "Записано: $target"
} else {
    ($all -join "`n") | Write-Host
}

if ($mismatches -gt 0) {
    Write-Host "РАСХОЖДЕНИЙ: $mismatches"
    exit 1
}
Write-Host "Все контрольные суммы совпали."
