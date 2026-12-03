# Убирает из готового LLVM IR атрибуты новых версий LLVM, которые не понимают
# старые clang (15-19): memory(...), captures(...), range(...), nofpclass(...).
# Атрибуты — подсказки оптимизатору; их удаление не меняет семантику, но делает
# рантайм переносимым. Запускается после генерации .ll в tools/gen-*.ps1.
param(
    [Parameter(Mandatory = $true)]
    [string[]]$Paths
)

if ($Paths.Count -eq 1 -and $Paths[0].Contains(";")) {
    $Paths = @($Paths[0] -split ";")
}

$patterns = @(
    'memory\([^()]*\)',
    'captures\([^()]*\)',
    'range\([^()]*\)',
    'nofpclass\([^()]*\)'
)

foreach ($path in $Paths) {
    if (-not (Test-Path $path)) {
        throw "нет файла $path"
    }
    $text = [System.IO.File]::ReadAllText($path)
    $before = $text.Length
    foreach ($pattern in $patterns) {
        $text = [regex]::Replace($text, $pattern, '')
    }
    [System.IO.File]::WriteAllText($path, $text, (New-Object System.Text.UTF8Encoding($false)))
    Write-Host ("нормализован {0}: {1} -> {2} байт" -f (Split-Path -Leaf $path), $before, $text.Length)
}
