# Проверка кодировки консоли Windows.
#
# КОМПИЛЯТОР И ПРОГРАММЫ KOR печатают по-русски, то есть в UTF-8. Консоль
# Windows по умолчанию однобайтовая (866 или 1251), поэтому проверка делает так:
#
#   1. принудительно ставит однобайтовую кодовую страницу 866;
#   2. запускает программу KOR и жмёт на ввод;
#   3. В ЭТОТ МОМЕНТ меряет кодовую страницу - она обязана быть 65001 (UTF-8);
#   4. после завершения меряет снова - кодовая страница обязана вернуться к 866.
#
# Запуск:  powershell -ExecutionPolicy Bypass -File tools\check-encoding.ps1

$ErrorActionPreference = 'Continue'

function Get-ConsoleCp {
    $out = cmd /c chcp
    if ($out -match '(\d+)') { return [int]$Matches[1] }
    return -1
}

$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$korc = Join-Path $root 'target\release\korc.exe'
$probe = Join-Path $root 'tools\encoding_probe.kor'

if (-not [System.IO.File]::Exists($korc)) {
    Write-Host "Компилятор не найден: $korc" -ForegroundColor Red
    Write-Host "Соберите его: cargo build --release" -ForegroundColor Yellow
    exit 1
}

cmd /c chcp 866 | Out-Null
Write-Host "code page before : $(Get-ConsoleCp)"

$proc = New-Object System.Diagnostics.Process
$proc.StartInfo.FileName = $korc
$proc.StartInfo.Arguments = "run `"$probe`""
$proc.StartInfo.UseShellExecute = $false
$proc.StartInfo.RedirectStandardInput = $true
$proc.StartInfo.RedirectStandardOutput = $true
$proc.StartInfo.RedirectStandardError = $true
$proc.StartInfo.WorkingDirectory = $root
$null = $proc.Start()

Start-Sleep -Milliseconds 2500
$during = Get-ConsoleCp
Write-Host "code page during : $during"

$proc.StandardInput.WriteLine("42")
$proc.StandardInput.Close()
$stdout = $proc.StandardOutput.ReadToEnd()
$stderr = $proc.StandardError.ReadToEnd()
$proc.WaitForExit()

$after = Get-ConsoleCp
Write-Host "code page after  : $after"
Write-Host "exit code        : $($proc.ExitCode)"
Write-Host "program output   : $($stdout -replace "`r`n", ' | ')"
if ($stderr) { Write-Host "stderr           : $stderr" }

if ($during -eq 65001 -and $after -eq 866) {
    Write-Host "RESULT           : OK" -ForegroundColor Green
} else {
    Write-Host "RESULT           : FAIL (during=$during, after=$after)" -ForegroundColor Red
    exit 1
}
