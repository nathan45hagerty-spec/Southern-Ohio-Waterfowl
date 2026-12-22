$ErrorActionPreference = "Stop"
$SiteRoot = Split-Path -Parent $PSScriptRoot
Set-Location $SiteRoot

$Python = Get-Command py -ErrorAction SilentlyContinue
if ($Python) {
    & py -m http.server 8000 --bind 0.0.0.0
    exit $LASTEXITCODE
}

$Python = Get-Command python -ErrorAction SilentlyContinue
if ($Python) {
    & python -m http.server 8000 --bind 0.0.0.0
    exit $LASTEXITCODE
}

Write-Error "Python was not found. Install Python 3 or configure IIS/nginx/Apache, then serve this folder on a CloudShare-supported port."
