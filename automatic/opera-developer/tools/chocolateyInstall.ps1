$ErrorActionPreference = 'Stop'
$toolsPath = (Split-Path -Parent $MyInvocation.MyCommand.Definition)
. "$toolsPath\helpers.ps1"

$pp = Get-PackageParameters

$parameters += if ($pp.NoDesktopShortcut)     { " /desktopshortcut 0"; Write-Host "Desktop shortcut won't be created" }
$parameters += if ($pp.NoTaskbarShortcut)     { " /pintotaskbar 0"; Write-Host "Opera won't be pinned to taskbar" }

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url            = 'https://get.geo.opera.com/pub/opera-developer/143.0.6102.0/win/Opera_Developer_143.0.6102.0_Setup.exe'
  url64          = 'https://get.geo.opera.com/pub/opera-developer/143.0.6102.0/win/Opera_Developer_143.0.6102.0_Setup_x64.exe'
  checksum       = 'def5179ea1e9fcefdf0097a9deedc4449dc2b9b0e7db17524ff3fe2d8534738e'
  checksum64     = '84307e667d3f29d3d61b35fcbbcd3e8919ae8a3a9495afcfec193c15b1e07e39'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  silentArgs     = '/install /silent /launchopera 0 /setdefaultbrowser 0' + $parameters
  validExitCodes = @(0)
}

$version = '143.0.6102.0'
if (!$Env:ChocolateyForce -and (IsVersionAlreadyInstalled $version)) {
  Write-Output "Opera $version is already installed. Skipping download and installation."
} else {
  Install-ChocolateyPackage @packageArgs
}
