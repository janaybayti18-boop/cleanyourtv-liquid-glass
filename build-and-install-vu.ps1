# Build and install launcher using the upstream Windows helper.
param([Parameter(Mandatory=$true)][string]$TvHost)
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    & (Join-Path $PSScriptRoot 'launcher\build-and-install.ps1') -TvHost $TvHost
    if ($LASTEXITCODE) { throw 'Launcher build/install failed' }
} finally { Pop-Location }
