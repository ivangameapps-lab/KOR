# Micro battle: KOR vs C++ vs Rust.
#
#   powershell -ExecutionPolicy Bypass -File bench\micro_run.ps1
#
# Builds bench/micro/{loop,mem,fib,sqsum}.{kor,cpp,rs} and runs each binary
# $Runs times, keeping the minimum time. All three languages are compiled with
# the same -O3 and -march=native / -C target-cpu=native.

param([int]$Runs = 5)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$dir = Join-Path $root "bench\micro"
$korc = Join-Path $root "target\release\korc.exe"
$clang = "C:\Program Files\LLVM\bin\clang.exe"
$clangpp = "C:\Program Files\LLVM\bin\clang++.exe"
$tests = @("loop", "mem", "fib", "sqsum", "sqxor")

function Build-All {
    foreach ($name in $tests) {
        & $clangpp -O3 -march=native -std=c++17 (Join-Path $dir "$name.cpp") -o (Join-Path $dir "${name}_cpp.exe")
        if ($LASTEXITCODE -ne 0) { throw "$name.cpp: build failed" }
        rustc -C opt-level=3 -C target-cpu=native (Join-Path $dir "$name.rs") -o (Join-Path $dir "${name}_rs.exe")
        if ($LASTEXITCODE -ne 0) { throw "$name.rs: build failed" }
        & $korc build (Join-Path $dir "$name.kor") | Out-Null
        & $clang -O3 -march=native -Wno-override-module (Join-Path $dir "$name.ll") -o (Join-Path $dir "${name}_kor.exe") -lws2_32
        if ($LASTEXITCODE -ne 0) { throw "$name.kor: build failed" }
    }
}

function Measure-One {
    param([string]$Exe, [string]$Argument = "")
    $best = $null
    $line = ""
    for ($i = 0; $i -lt $Runs; $i += 1) {
        if ($Argument -ne "") {
            $output = & $Exe $Argument
        } else {
            $output = & $Exe
        }
        if ($LASTEXITCODE -ne 0) { throw "$Exe exited with $LASTEXITCODE" }
        $match = [regex]::Match($output, "Time:\s*(\d+)\s*us")
        if (-not $match.Success) { throw "${Exe}: unexpected output: $output" }
        $us = [int]$match.Groups[1].Value
        if ($null -eq $best -or $us -lt $best) { $best = $us; $line = $output }
    }
    $result = ""
    $r = [regex]::Match($line, "Result:\s*(-?\d+)")
    if (-not $r.Success) { $r = [regex]::Match($line, "fib\(42\)\s*=\s*(-?\d+)") }
    if ($r.Success) { $result = $r.Groups[1].Value }
    return [pscustomobject]@{ Us = $best; Result = $result }
}

# KOR ???????????????? num ?????? ???????????????? i64, C++/Rust ??? ?????? u64: ???????????????????? ???? ???????????? 2^64.
function Same-Result {
    param([string]$A, [string]$B)
    if ($A -eq $B) { return $true }
    if ([string]::IsNullOrEmpty($A) -or [string]::IsNullOrEmpty($B)) { return $true }
    try {
        $x = [System.Numerics.BigInteger]::Parse($A)
        $y = [System.Numerics.BigInteger]::Parse($B)
        $mod = [System.Numerics.BigInteger]::Parse("18446744073709551616")
        return (((($x - $y) % $mod) + $mod) % $mod) -eq 0
    } catch { return $false }
}

Build-All
Write-Host ""
Write-Host ("{0,-8} {1,10} {2,10} {3,10} {4,9} {5,9}" -f "test", "KOR us", "C++ us", "Rust us", "KOR/C++", "KOR/Rust")
Write-Host ("-" * 62)

foreach ($name in $tests) {
    $argument = if ($name -eq "fib") { "42" } elseif ($name -eq "sqsum" -or $name -eq "sqxor") { "100000000" } else { "" }
    $k = Measure-One (Join-Path $dir "${name}_kor.exe") $argument
    $c = Measure-One (Join-Path $dir "${name}_cpp.exe") $argument
    $r = Measure-One (Join-Path $dir "${name}_rs.exe") $argument
    $same = (Same-Result $k.Result $c.Result) -and (Same-Result $k.Result $r.Result)
    $mark = if ($same) { "" } else { "MISMATCH" }
    Write-Host ("{0,-8} {1,10} {2,10} {3,10} {4,9} {5,9} {6}" -f `
        $name, $k.Us, $c.Us, $r.Us, ("x{0:N2}" -f ($c.Us / $k.Us)), ("x{0:N2}" -f ($r.Us / $k.Us)), $mark)
}
