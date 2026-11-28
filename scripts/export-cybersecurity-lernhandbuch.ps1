[CmdletBinding()]
param(
    [switch]$InstallTools,
    [string]$Source = (Join-Path $PSScriptRoot '..\docs\cybersecurity-lernhandbuch-de.md'),
    [string]$OutputDirectory = (Join-Path $PSScriptRoot '..\dist\cybersecurity-lernhandbuch')
)

$ErrorActionPreference = 'Stop'
$Source = [System.IO.Path]::GetFullPath($Source)
$OutputDirectory = [System.IO.Path]::GetFullPath($OutputDirectory)

if (-not (Test-Path -LiteralPath $Source -PathType Leaf)) {
    throw "Markdown-Quelldatei nicht gefunden: $Source"
}

function Find-Command([string]$Name) {
    return Get-Command $Name -ErrorAction SilentlyContinue
}

$pandoc = Find-Command 'pandoc'
$xelatex = Find-Command 'xelatex'

if ($InstallTools) {
    $winget = Find-Command 'winget'
    if (-not $winget) {
        throw 'winget wurde nicht gefunden. Installiere Pandoc und MiKTeX manuell über ihre offiziellen Websites.'
    }

    if (-not $pandoc) {
        & $winget.Source install --exact --id JohnMacFarlane.Pandoc --accept-package-agreements --accept-source-agreements
        if ($LASTEXITCODE -ne 0) { throw "Pandoc-Installation fehlgeschlagen (Exitcode $LASTEXITCODE)." }
    }
    if (-not $xelatex) {
        & $winget.Source install --exact --id MiKTeX.MiKTeX --accept-package-agreements --accept-source-agreements
        if ($LASTEXITCODE -ne 0) { throw "MiKTeX-Installation fehlgeschlagen (Exitcode $LASTEXITCODE)." }
    }

    Write-Host 'Installationsversuche abgeschlossen. Öffne ein neues PowerShell-Fenster und führe das Skript erneut ohne -InstallTools aus.'
    exit 0
}

if (-not $pandoc) {
    throw 'Pandoc fehlt. Installiere es von https://pandoc.org/installing.html oder führe dieses Skript mit -InstallTools aus (winget erforderlich).'
}
if (-not $xelatex) {
    throw 'Eine PDF-Engine fehlt. Installiere MiKTeX von https://miktex.org/download oder führe dieses Skript mit -InstallTools aus (winget erforderlich).'
}

New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$baseName = 'cybersecurity-lernhandbuch-de'
$pdfPath = Join-Path $OutputDirectory "$baseName.pdf"
$txtPath = Join-Path $OutputDirectory "$baseName.txt"

# Erstelle zusätzlich eine gut lesbare Klartextfassung.
$markdown = Get-Content -LiteralPath $Source -Raw -Encoding UTF8
$plainText = $markdown -replace '(?m)^#{1,6}\s+', ''
$plainText = $plainText -replace '\*\*(.*?)\*\*', '$1'
$plainText = $plainText -replace '\*(.*?)\*', '$1'
$plainText = $plainText -replace '`([^`]*)`', '$1'
$plainText = $plainText -replace '\[(.*?)\]\((https?://[^)]+)\)', '$1 ($2)'
$plainText = $plainText -replace '(?m)^>\s?', ''
Set-Content -LiteralPath $txtPath -Value $plainText -Encoding UTF8

# XeLaTeX unterstützt deutsche Umlaute und Sonderzeichen.
& $pandoc.Source $Source --standalone --from markdown --pdf-engine=xelatex --output $pdfPath
if ($LASTEXITCODE -ne 0) {
    Remove-Item -LiteralPath $pdfPath -Force -ErrorAction SilentlyContinue
    throw 'PDF-Erstellung fehlgeschlagen. Prüfe die Pandoc-/MiKTeX-Installation und führe das Skript erneut aus.'
}

Write-Host "Fertig. Dateien erstellt:`n  $pdfPath`n  $txtPath"
