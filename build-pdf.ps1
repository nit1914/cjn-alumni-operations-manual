# Regenerate CJN_Alumni_Operations_Manual_v4.0.pdf from index.html
param(
    [string]$Output = "CJN_Alumni_Operations_Manual_v4.0.pdf"
)

$ErrorActionPreference = "Stop"
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$htmlPath = Join-Path $dir "index.html"
$pdfPath = Join-Path $dir $Output

$browser = @(
    "C:\Program Files\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
    "C:\Program Files\Microsoft\Edge\Application\msedge.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $browser) {
    throw "Could not find Google Chrome or Microsoft Edge."
}

$htmlUri = ([System.Uri]$htmlPath).AbsoluteUri
Write-Host "Exporting $htmlUri -> $pdfPath using $browser ..."
& $browser --headless --disable-gpu --no-pdf-header-footer --print-to-pdf="$pdfPath" "$htmlUri"
Write-Host "Done: $pdfPath"
