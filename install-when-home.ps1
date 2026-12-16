# Windows setup helper: review upstream launcher behavior and back up the TV before running.
param(
    [Parameter(Mandatory=$true)][string]$TvHost,
    [switch]$NowPlaying,
    [switch]$NewsScreensaver
)
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$py = Join-Path $root 'tools\venv\Scripts\python.exe'
$tv = Join-Path $root 'tools\tv.py'
$env:TV_HOST = $TvHost
if (-not (Test-Path $py)) {
    python -m venv (Join-Path $root 'tools\venv')
    if ($LASTEXITCODE) { throw 'Python venv creation failed' }
    & $py -m pip install -r (Join-Path $root 'tools\requirements.txt')
    if ($LASTEXITCODE) { throw 'Python dependencies failed' }
}
if ((Read-Host 'Have you backed up this TV and verified model compatibility and stock Home recovery? Type YES') -cne 'YES') { throw 'Nothing installed' }
Push-Location $root
try {
    & (Join-Path $root 'build-and-install-vu.ps1') -TvHost $TvHost
    if ($LASTEXITCODE) { throw 'Launcher installation failed' }
    if ($NowPlaying) {
        & $py $tv 'cmd notification allow_listener com.gathin.tvhome/com.gathin.tvhome.NowPlayingListener'
        if ($LASTEXITCODE) { throw 'Notification access command failed' }
    }
    if ($NewsScreensaver) {
        & (Join-Path $root 'addons\news-screensaver\build-and-install.ps1') -TvHost $TvHost
        if ($LASTEXITCODE) { throw 'Screensaver build/install failed' }
        & (Join-Path $root 'addons\news-screensaver\setup.ps1') -TvHost $TvHost -IdleMinutes 5
        if ($LASTEXITCODE) { throw 'Screensaver setup failed' }
    }
} finally { Pop-Location }
Write-Host 'Test Home, Inputs and streaming. Turn off debugging and revoke authorizations when finished.'
