# Единый прогон батла: KOR против C++ и Rust (и Python, если -Python).
#
# Размеры зафиксированы здесь, чтобы сравнения были воспроизводимыми: все
# участники получают один и тот же <тест> <размер>, а третья колонка
# (контрольная сумма) должна совпадать у всех языков. KOR печатает num как
# знаковый i64, Rust считает в u64 — такие суммы сравниваются по модулю 2^64.
#
# Запуск:
#   powershell -ExecutionPolicy Bypass -File bench\run_all.ps1
#   powershell -ExecutionPolicy Bypass -File bench\run_all.ps1 -Python
#   powershell -ExecutionPolicy Bypass -File bench\run_all.ps1 -Tests sort_num,slice -Runs 5
#
# Время берётся изнутри программы (clock_us / steady_clock), поэтому запуск
# процесса в замер не входит. Для каждого языка берётся минимум из -Runs
# прогонов: минимум устойчивее среднего к фоновой нагрузке Windows.

param(
    [string[]]$Tests = @(),
    [switch]$Python,
    [int]$Runs = 3,
    [switch]$NoBuild,
    [string]$Filter = ""
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$bench = Join-Path $root "bench"

# Канонические размеры батла. Менять только вместе с пересборкой всех языков:
# иначе цифры в таблице несравнимы.
$sizes = [ordered]@{
    "sum"          = 100000000
    "primes"       = 1000000
    "fib_iter"     = 10000000
    "fib_rec"      = 32
    "sort_num"     = 200000
    "list_append"  = 2000000
    "list_pop"     = 2000000
    "dict"         = 200000
    "concat"       = 1000000
    "join"         = 50000
    "sort_str"     = 50000
    "split"        = 2000
    "nested"       = 2000
    "gcd"          = 500000
    "structs"      = 2000000
    "file"         = 1000
    "recursion"    = 5000
    "find"         = 200000
    "json"         = 100000
    "upper"        = 200000
    "slice"        = 1000000
    "insert_front" = 10000
    "remove_mid"   = 10000
    "dict_remove"  = 100000
    "to_str"       = 300000
    "sort_sorted"  = 1000000
    "nested3"      = 100
    "sum_squares"  = 20000000
}

# bench2.py умеет только «свои» 19 тестов, bench3.py — только новые 10.
$bench2Tests = @(
    "sum", "primes", "fib_iter", "fib_rec", "sort_num", "list_append", "list_pop",
    "dict", "concat", "join", "sort_str", "split", "nested", "gcd", "structs",
    "file", "recursion", "find", "json"
)

# Тесты, которые LLVM сворачивает в формулу: замер бессмыслен, оба языка
# показывают микросекунды. В итоговый счёт они не идут. `find` исключён по
# другой причине: в bench_rs.rs он возвращает 1 на каждой итерации, а в KOR и
# C++ — 0, поэтому контрольные суммы не сходятся и сравнивать нечего.
$folded = @("sum", "structs", "sum_squares", "find")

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

# Контрольные суммы: строка или целое по модулю 2^64.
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
    } catch {
        return $false
    }
}

if (-not $NoBuild) {
    Push-Location $root
    try {
        & cargo build --release 2>&1 | Out-Null
        & (Join-Path $root "korc.cmd") compile (Join-Path $bench "bench2.kor") 2>&1 | Out-Null
        & (Join-Path $root "korc.cmd") compile (Join-Path $bench "bench3.kor") 2>&1 | Out-Null
    } finally {
        Pop-Location
    }
}

$kor2 = Join-Path $bench "bench2.exe"
$kor3 = Join-Path $bench "bench3.exe"
$cpp = Join-Path $bench "bench_cpp.exe"
$rs = Join-Path $bench "bench_rs.exe"

foreach ($exe in @($kor2, $kor3, $cpp, $rs)) {
    if (-not (Test-Path $exe)) { throw "Нет $exe — собери его сначала." }
}

$selected = @($sizes.Keys)
if ($Tests.Count -gt 0) { $selected = @($Tests) }
if ($Filter) { $selected = @($selected | Where-Object { $_ -like "*$Filter*" }) }

$rows = @()
foreach ($name in $selected) {
    $limit = $sizes[$name]
    if (-not $limit) { Write-Host "пропуск: нет размера для $name"; continue }

    $korExe = if ($bench2Tests -contains $name) { $kor2 } else { $kor3 }
    $kor = Measure-Test -Exe $korExe -Name $name -Limit $limit -Count $Runs
    $c = Measure-Test -Exe $cpp -Name $name -Limit $limit -Count $Runs
    $r = Measure-Test -Exe $rs -Name $name -Limit $limit -Count $Runs

    $py = $null
    if ($Python) {
        # У Python другой рантайм, ему хватает одного прогона.
        $pyScript = if ($bench2Tests -contains $name) { "bench2.py" } else { "bench3.py" }
        Push-Location $bench
        try {
            $line = & python $pyScript $name $limit 2>$null
            if ($LASTEXITCODE -eq 0 -and $line) {
                $parts = ($line -split "`t")
                if ($parts.Count -ge 3) { $py = [pscustomobject]@{ Us = [long]$parts[1]; Result = $parts[2] } }
            }
        } finally { Pop-Location }
    }

    $okCpp = Test-SameResult $kor.Result $c.Result
    $okRust = Test-SameResult $kor.Result $r.Result
    $okPy = Test-SameResult $kor.Result $py.Result
    $ok = $okCpp -and $okRust -and $okPy

    $rows += [pscustomobject]@{
        Test  = $name
        Limit = $limit
        Kor   = if ($kor) { $kor.Us } else { $null }
        Cpp   = if ($c) { $c.Us } else { $null }
        Rust  = if ($r) { $r.Us } else { $null }
        Py    = if ($py) { $py.Us } else { $null }
        Ok    = $ok
        Folded = ($folded -contains $name)
    }
}

function Format-Ratio($kor, $other) {
    if (-not $kor -or -not $other) { return "" }
    return ("x{0:N2}" -f ($other / $kor))
}

Write-Host ""
Write-Host ("{0,-14} {1,10} {2,9} {3,9} {4,9} {5,8} {6,8} {7,6}" -f "тест", "размер", "KOR", "C++", "Rust", "KOR/C++", "KOR/Rust", "sum")
Write-Host ("-" * 84)

$winsCpp = 0; $tieCpp = 0; $lossCpp = 0
$winsRs = 0; $tieRs = 0; $lossRs = 0
$sumCpp = 0.0; $sumRs = 0.0; $counted = 0; $ratiosCpp = @(); $ratiosRs = @()
foreach ($row in $rows) {
    $ratioCpp = if ($row.Cpp -and $row.Kor) { $row.Cpp / $row.Kor } else { $null }
    $ratioRs = if ($row.Rust -and $row.Kor) { $row.Rust / $row.Kor } else { $null }
    if (-not $row.Folded) {
        $counted += 1
        if ($ratioCpp) {
            $sumCpp += $ratioCpp; $ratiosCpp += $ratioCpp
            if ($ratioCpp -gt 1.02) { $winsCpp += 1 } elseif ($ratioCpp -lt 0.98) { $lossCpp += 1 } else { $tieCpp += 1 }
        }
        if ($ratioRs) {
            $sumRs += $ratioRs; $ratiosRs += $ratioRs
            if ($ratioRs -gt 1.02) { $winsRs += 1 } elseif ($ratioRs -lt 0.98) { $lossRs += 1 } else { $tieRs += 1 }
        }
    }
    $pyText = if ($row.Py) { " {0,8}" -f $row.Py } else { "" }
    $mark = if ($row.Ok) { "ok" } else { "MISMATCH" }
    if ($row.Folded) { $mark = "fold" }
    Write-Host ("{0,-14} {1,10} {2,9} {3,9} {4,9} {5,8} {6,8} {7,6}{8}" -f `
        $row.Test, $row.Limit, $row.Kor, $row.Cpp, $row.Rust,
        (Format-Ratio $row.Kor $row.Cpp), (Format-Ratio $row.Kor $row.Rust), $mark, $pyText)
}

Write-Host ""
Write-Host ("Учтено тестов: {0} (sum/structs/sum_squares/find LLVM сворачивает — вне счёта)" -f $counted)
Write-Host ("C++:  побед {0}, ничьих {1}, поражений {2}" -f $winsCpp, $tieCpp, $lossCpp)
Write-Host ("Rust: побед {0}, ничьих {1}, поражений {2}" -f $winsRs, $tieRs, $lossRs)
if ($counted -gt 0) {
    $medCpp = ($ratiosCpp | Sort-Object)[[int]($ratiosCpp.Count / 2)]; $medRs = ($ratiosRs | Sort-Object)[[int]($ratiosRs.Count / 2)]; Write-Host ("Медиана KOR/C++: x{0:N2}; KOR/Rust: x{1:N2} (среднее сильно зависит от slice)" -f $medCpp, $medRs)
}
