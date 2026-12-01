# Регистрирует .kor в текущем пользователе: иконка + запуск через korc run.
# Админ не нужен: пишем в HKCU\Software\Classes.

$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$icon = Join-Path $root "assets\kor.ico"
$korc = Join-Path $root "target\release\korc.exe"

if (-not (Test-Path $icon)) { throw "Нет иконки: $icon" }
if (-not (Test-Path $korc)) { throw "Нет компилятора: $korc (собери cargo build --release)" }

$classes = "HKCU:\Software\Classes"
$extension = Join-Path $classes ".kor"
$program = Join-Path $classes "KORScript"

New-Item -Path $extension -Force | Out-Null
Set-ItemProperty -Path $extension -Name "(Default)" -Value "KORScript"

New-Item -Path $program -Force | Out-Null
Set-ItemProperty -Path $program -Name "(Default)" -Value "KOR Script"

New-Item -Path (Join-Path $program "DefaultIcon") -Force | Out-Null
Set-ItemProperty -Path (Join-Path $program "DefaultIcon") -Name "(Default)" -Value "$icon,0"

New-Item -Path (Join-Path $program "shell\open\command") -Force | Out-Null
Set-ItemProperty -Path (Join-Path $program "shell\open\command") -Name "(Default)" -Value "`"$korc`" run `"%1`""

Write-Host "Готово: .kor -> $korc"
Write-Host "Иконка: $icon"
