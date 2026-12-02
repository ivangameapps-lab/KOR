# Прогон 50 базовых задач: KOR против C++ и Rust.
#
#   powershell -ExecutionPolicy Bypass -File bench\bench4_run.ps1
#   powershell -ExecutionPolicy Bypass -File bench\bench4_run.ps1 -Runs 7 -Tests sum,primes
#
# Каждый тест получает одинаковый <тест> <размер> во всех языках, третья
# колонка (контрольная сумма) сверяется по модулю 2^64: KOR печатает num как
# знаковый i64, Rust считает в u64.

param(
    [string[]]$Tests = @(),
    [int]$Runs = 5
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$bench = Join-Path $root "bench"

$sizes = [ordered]@{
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

function Measure-Test {
    param([string]$Exe, [string]$Name, [long]$Limit, [int]$Count)
    $best = $null
    $result = $null
    for ($i = 0; $i -lt $Count; $i += 1) {
        $line = & $Exe $Name $Limit 2>$null
        if ($LASTEXITCODE -ne 0 -or -not $line) { return $null }
        $parts = ($line -split "`t")
        if ($parts.Count -lt 3) { return $null }
        $us = [long]$parts[1].Trim()
        $result = $parts[2].Trim()
        if ($null -eq $best -or $us -lt $best) { $best = $us }
    }
    return [pscustomobject]@{ Us = $best; Result = $result }
}

function Test-SameResult {
    param([string]$A, [string]$B)
    if ([string]::IsNullOrEmpty($A) -or [string]::IsNullOrEmpty($B)) { return $true }
    if ($A -eq $B) { return $true }
    try {
        [void][System.Numerics.BigInteger]
        $x = [System.Numerics.BigInteger]::Parse($A)
        $y = [System.Numerics.BigInteger]::Parse($B)
        $mod = [System.Numerics.BigInteger]::Parse("18446744073709551616")
        return (((($x - $y) % $mod) + $mod) % $mod) -eq 0
    } catch { return $false }
}

$kor = Join-Path $bench "bench4.exe"
$cpp = Join-Path $bench "bench4_cpp.exe"
$rs = Join-Path $bench "bench4_rs.exe"
foreach ($exe in @($kor, $cpp, $rs)) {
    if (-not (Test-Path $exe)) { throw "Нет $exe" }
}

$selected = @($sizes.Keys)
if ($Tests.Count -gt 0) { $selected = @($Tests) }

$rows = @()
foreach ($name in $selected) {
    $limit = $sizes[$name]
    if (-not $limit) { continue }
    $k = Measure-Test -Exe $kor -Name $name -Limit $limit -Count $Runs
    $c = Measure-Test -Exe $cpp -Name $name -Limit $limit -Count $Runs
    $r = Measure-Test -Exe $rs -Name $name -Limit $limit -Count $Runs
    $ok = (Test-SameResult $k.Result $c.Result) -and (Test-SameResult $k.Result $r.Result)
    $rows += [pscustomobject]@{
        Test = $name; Limit = $limit
        Kor = $k.Us; Cpp = $c.Us; Rust = $r.Us; Ok = $ok
    }
}

Write-Host ""
Write-Host ("{0,-14} {1,10} {2,9} {3,9} {4,9} {5,8} {6,8}" -f "тест", "размер", "KOR", "C++", "Rust", "KOR/C++", "KOR/Rust")
Write-Host ("-" * 76)

$foldRows = @("fact", "split", "strcmp", "trim")
$winsCpp = 0; $tieCpp = 0; $lossCpp = 0
$winsRs = 0; $tieRs = 0; $lossRs = 0
$ratiosCpp = @(); $ratiosRs = @()
foreach ($row in $rows) {
    $isFold = $foldRows -contains $row.Test
    $rc = if (-not $isFold -and $row.Cpp -and $row.Kor) { $row.Cpp / $row.Kor } else { $null }
    $rr = if (-not $isFold -and $row.Rust -and $row.Kor) { $row.Rust / $row.Kor } else { $null }
    if ($rc) {
        $ratiosCpp += $rc
        if ($rc -gt 1.02) { $winsCpp += 1 } elseif ($rc -lt 0.98) { $lossCpp += 1 } else { $tieCpp += 1 }
    }
    if ($rr) {
        $ratiosRs += $rr
        if ($rr -gt 1.02) { $winsRs += 1 } elseif ($rr -lt 0.98) { $lossRs += 1 } else { $tieRs += 1 }
    }
    $fmt = { param($v) if ($v) { "x{0:N2}" -f $v } else { "" } }
    Write-Host ("{0,-14} {1,10} {2,9} {3,9} {4,9} {5,8} {6,8} {7}" -f `
        $row.Test, $row.Limit, $row.Kor, $row.Cpp, $row.Rust,
        $(if ($isFold) { "fold" } else { & $fmt $rc }), $(if ($isFold) { "fold" } else { & $fmt $rr }), $(if ($row.Ok) { "" } else { "MISMATCH" }))
}

Write-Host ""
Write-Host ("C++:  побед {0}, ничьих {1}, поражений {2} (без fold)" -f $winsCpp, $tieCpp, $lossCpp)
Write-Host ("Rust: побед {0}, ничьих {1}, поражений {2} (без fold)" -f $winsRs, $tieRs, $lossRs)
if ($ratiosCpp.Count -gt 0) {
    $medCpp = ($ratiosCpp | Sort-Object)[[int]($ratiosCpp.Count / 2)]
    $medRs = ($ratiosRs | Sort-Object)[[int]($ratiosRs.Count / 2)]
    Write-Host ("Медиана KOR/C++: x{0:N2}; KOR/Rust: x{1:N2}" -f $medCpp, $medRs)
}
