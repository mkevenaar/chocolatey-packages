$ErrorActionPreference = 'Stop'
$toolsPath = (Split-Path -Parent $MyInvocation.MyCommand.Definition)
. "$toolsPath\helpers.ps1"

$pp = Get-PackageParameters

$parameters += if ($pp.NoDesktopShortcut)     { " /desktopshortcut 0"; Write-Host "Desktop shortcut won't be created" }
$parameters += if ($pp.NoTaskbarShortcut)     { " /pintotaskbar 0"; Write-Host "Opera won't be pinned to taskbar" }

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url            = 'https://get.geo.opera.com/pub/opera-developer/144.0.6129.0/win/Opera_Developer_144.0.6129.0_Setup.exe'
  url64          = 'https://get.geo.opera.com/pub/opera-developer/144.0.6129.0/win/Opera_Developer_144.0.6129.0_Setup_x64.exe'
  checksum       = '7fc114d9ca65ae1f8d7efa86044da5a28acebd2c2518c1753582d58ebbd5c860'
  checksum64     = '1bf322e9819995217894bc9ab73f47398f1e6e97ca9afe88c562e05e88a8ea3a'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  silentArgs     = '/install /silent /launchopera 0 /setdefaultbrowser 0' + $parameters
  validExitCodes = @(0)
}

$version = '144.0.6129.0'
if (!$Env:ChocolateyForce -and (IsVersionAlreadyInstalled $version)) {
  Write-Output "Opera $version is already installed. Skipping download and installation."
} else {
  Install-ChocolateyPackage @packageArgs
}
