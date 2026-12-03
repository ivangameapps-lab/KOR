# Сравнение скорости компиляции: настоящий korc (Rust, весь язык) и
# selfhost/korc.kor (компилятор ПОДМНОЖЕСТВА KOR — не всего языка).
#
# Меряется медиана по -Runs запусков:
#   korc IR   — korc build  (KOR -> LLVM IR, без clang)
#   korc exe  — korc compile (KOR -> IR -> clang -O3 -> exe)
#   self C    — selfhost/korc.kor (KOR -> C)
#   clang C   — clang -O3 (C -> exe)
#   self всего— self C + clang C
param([int]$Runs = 5)

$ErrorActionPreference = 'Stop'
$selfhost = $PSScriptRoot
$root = Split-Path -Parent $selfhost

$korc = Join-Path $root 'target\release\korc.exe'
if (-not (Test-Path $korc)) {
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

# Компилятор на KOR собираем настоящим korc.
& $korc compile (Join-Path $selfhost 'korc.kor') 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'не удалось собрать korc.kor' }
$self = Join-Path $selfhost 'korc.exe'

# Большая программа на подмножестве: 300 функций и main с 300 вызовами.
$bigPath = Join-Path $out 'big.kor'
if (-not (Test-Path $bigPath)) {
    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add('level_mem := auto')
    $lines.Add('')
    for ($i = 0; $i -lt 300; $i++) {
        $lines.Add("fc f$i(num:x) -> num {")
        $lines.Add('    num:a = x + 1')
        $lines.Add('    num:b = a * 3')
        $lines.Add("    num:c = b - $i")
        $lines.Add('    if c > a {')
        $lines.Add('        return c')
        $lines.Add('    }')
        $lines.Add('    return a + b')
        $lines.Add('}')
        $lines.Add('')
    }
    $lines.Add('fc main() -> void {')
    $lines.Add('    num:total = 0')
    for ($i = 0; $i -lt 300; $i++) {
        $lines.Add("    total = total + f$i($i)")
    }
    $lines.Add('    print(total)')
    $lines.Add('}')
    [System.IO.File]::WriteAllText($bigPath, ($lines -join "`n") + "`n", (New-Object System.Text.UTF8Encoding($false)))
}

function Median-Ms {
    param([scriptblock]$Action, [int]$Count)
    $times = @()
    for ($i = 0; $i -lt $Count; $i++) {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        & $Action 2>&1 | Out-Null
        $sw.Stop()
        $times += $sw.Elapsed.TotalMilliseconds
    }
    $sorted = $times | Sort-Object
    return [math]::Round($sorted[[int]($sorted.Count / 2)], 1)
}

function Bench-Program {
    param([string]$Label, [string]$Path, [bool]$Selfhost)

    $ir = Join-Path $out 'bench.ll'
    $exe = Join-Path $out 'bench.exe'
    $cPath = Join-Path $out 'bench.c'
    $cExe = Join-Path $out 'bench_c.exe'

    $irMs = Median-Ms { & $korc build $Path } $Runs
    $korcMs = Median-Ms { & $korc compile $Path } $Runs

    $selfMs = '-'
    $clangMs = '-'
    $totalMs = '-'
    if ($Selfhost) {
        $selfMs = Median-Ms { & $self $Path $cPath } $Runs
        $clangMs = Median-Ms { & $clang -O3 -Wno-parentheses-equality $cPath -o $cExe } $Runs
        $totalMs = [math]::Round([double]$selfMs + [double]$clangMs, 1)
    }

    [PSCustomObject]@{
        Программа = $Label
        'korc IR' = $irMs
        'korc exe' = $korcMs
        'self C' = $selfMs
        'clang C' = $clangMs
        'self всего' = $totalMs
    }
}

$rows = @()
$rows += Bench-Program 'hello.kor' (Join-Path $selfhost 'tests\hello.kor') $true
$rows += Bench-Program 'program.kor' (Join-Path $selfhost 'tests\program.kor') $true
$rows += Bench-Program 'big.kor (300 функций)' $bigPath $true
$rows += Bench-Program 'korc.kor (полный self-compile)' (Join-Path $selfhost 'korc.kor') $true

$rows | Format-Table -AutoSize | Out-String | Write-Host
Write-Host "Медиана по $Runs запускам, мс. Включает запуск процесса (~20-40 мс)."
Write-Host "'korc IR' — только фронтенд настоящего korc (KOR -> LLVM IR)."
Write-Host "'self C' — только фронтенд компилятора на KOR (KOR -> C)."
Write-Host "'self всего' — KOR -> C + clang -O3 -> exe."
