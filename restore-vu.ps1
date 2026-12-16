# Restore recorded package state; does not guess the stock launcher or DNS settings.
param(
    [Parameter(Mandatory=$true)][string]$TvHost,
    [Parameter(Mandatory=$true)][string]$List
)
$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $List -PathType Leaf)) { throw 'Original local debloat list is required' }
& (Join-Path $PSScriptRoot 'tools\restore.ps1') -TvHost $TvHost $List
if ($LASTEXITCODE) { throw 'Restore reported an error; verify TV state' }
Write-Host 'Check recorded stock Home, DNS, idle timeout, notification access and picture settings separately.'
