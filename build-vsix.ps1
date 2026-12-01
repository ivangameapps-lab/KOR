# Сборка пакета расширения VS Code для языка KOR и его установка.
#
# Зачем скрипт: версия расширения указана сразу в двух местах — в package.json
# и в extension.vsixmanifest. Если они разойдутся, VS Code молча отбросит
# расширение: файл .kor останется серым, а кнопка запуска не появится.
# Этот скрипт синхронизирует исходники, сверяет версии и ставит пакет.
#
# Файл должен быть сохранён в UTF-8 С BOM: PowerShell 5.1 иначе читает
# кириллицу как ANSI и ломает кавычки в строках.
#
# Запуск:  powershell -ExecutionPolicy Bypass -File build-vsix.ps1

$ErrorActionPreference = 'Stop'

$root     = Split-Path -Parent $MyInvocation.MyCommand.Path
$src      = Join-Path $root 'vscode-kor'
$vsixDir  = Join-Path $root 'vsix'
$extDir   = Join-Path $vsixDir 'extension'
$manifest = Join-Path $vsixDir 'extension.vsixmanifest'
$outDir   = Split-Path -Parent $root

# 1. Копируем исходники расширения в сборочную папку.
$files = @(
    @{ From = 'package.json';                To = 'package.json' },
    @{ From = 'extension.js';                To = 'extension.js' },
    @{ From = 'language-configuration.json'; To = 'language-configuration.json' },
    @{ From = 'README.md';                   To = 'README.md' },
    @{ From = 'syntaxes\kor.tmLanguage.json'; To = 'syntaxes\kor.tmLanguage.json' }
)
foreach ($f in $files) {
    $from = Join-Path $src $f.From
    $to   = Join-Path $extDir $f.To
    if (-not [System.IO.File]::Exists($from)) { throw "No source file: $from" }
    $parent = Split-Path -Parent $to
    if (-not [System.IO.Directory]::Exists($parent)) {
        [System.IO.Directory]::CreateDirectory($parent) | Out-Null
    }
    [System.IO.File]::Copy($from, $to, $true)
}
# 1b. Иконки: логотип расширения и тема иконок файлов.
$iconDirs = @('assets', 'fileicons')
foreach ($dir in $iconDirs) {
    $from = Join-Path $src $dir
    if (-not [System.IO.Directory]::Exists($from)) { continue }
    $to = Join-Path $extDir $dir
    if (-not [System.IO.Directory]::Exists($to)) {
        [System.IO.Directory]::CreateDirectory($to) | Out-Null
    }
    Get-ChildItem $from -File | ForEach-Object {
        [System.IO.File]::Copy($_.FullName, (Join-Path $to $_.Name), $true)
    }
}

Write-Host "Sources synced: vscode-kor -> vsix/extension"

# 2. Сверяем версию в package.json с версией в манифесте.
$pkgVersion = (Get-Content -Raw -Encoding UTF8 (Join-Path $extDir 'package.json') | ConvertFrom-Json).version
$manifestText = [System.IO.File]::ReadAllText($manifest, [System.Text.Encoding]::UTF8)
$manifestVersion = ([regex]::Match($manifestText, 'Identity[^>]*Version="([^"]+)"')).Groups[1].Value
if ($pkgVersion -ne $manifestVersion) {
    Write-Host "Version mismatch: package.json=$pkgVersion, vsixmanifest=$manifestVersion" -ForegroundColor Red
    $fixed = [regex]::Replace($manifestText, '(Identity[^>]*Version=")[^"]+(")', '${1}' + $pkgVersion + '${2}')
    [System.IO.File]::WriteAllText($manifest, $fixed, (New-Object System.Text.UTF8Encoding($false)))
    Write-Host "Manifest set to $pkgVersion" -ForegroundColor Yellow
}

# 3. Собираем .vsix. Compress-Archive не умеет расширение .vsix, а tar ломается
#    на квадратных скобках в [Content_Types].xml — используем System.IO.Compression.
Add-Type -AssemblyName System.IO.Compression.FileSystem
$out = Join-Path $outDir "kor-lang-$pkgVersion.vsix"
if ([System.IO.File]::Exists($out)) { [System.IO.File]::Delete($out) }
[System.IO.Compression.ZipFile]::CreateFromDirectory(
    $vsixDir, $out, [System.IO.Compression.CompressionLevel]::Optimal, $false)
Write-Host "Package built: $out ($((Get-Item $out).Length) bytes)"

# 4. Ставим расширение в VS Code.
if (Get-Command code -ErrorAction SilentlyContinue) {
    code --install-extension $out --force
    code --list-extensions --show-versions | Select-String 'kor-lang'
} else {
    Write-Host "code not found in PATH. Install manually: code --install-extension `"$out`"" -ForegroundColor Yellow
}
