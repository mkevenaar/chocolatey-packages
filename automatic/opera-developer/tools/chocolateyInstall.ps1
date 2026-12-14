$ErrorActionPreference = 'Stop'
$toolsPath = (Split-Path -Parent $MyInvocation.MyCommand.Definition)
. "$toolsPath\helpers.ps1"

$pp = Get-PackageParameters

$parameters += if ($pp.NoDesktopShortcut)     { " /desktopshortcut 0"; Write-Host "Desktop shortcut won't be created" }
$parameters += if ($pp.NoTaskbarShortcut)     { " /pintotaskbar 0"; Write-Host "Opera won't be pinned to taskbar" }

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url            = 'https://get.geo.opera.com/pub/opera-developer/143.0.6113.0/win/Opera_Developer_143.0.6113.0_Setup.exe'
  url64          = 'https://get.geo.opera.com/pub/opera-developer/143.0.6113.0/win/Opera_Developer_143.0.6113.0_Setup_x64.exe'
  checksum       = '8ee9b34157371182fdfb5bc2c98d9e1f74b50d60fc87c8f22f9ce97854b497d9'
  checksum64     = '3a61e5ceda99586b0452e07a0af900626f61d0705de8f0f43fff086670b13011'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  silentArgs     = '/install /silent /launchopera 0 /setdefaultbrowser 0' + $parameters
  validExitCodes = @(0)
}

$version = '143.0.6113.0'
if (!$Env:ChocolateyForce -and (IsVersionAlreadyInstalled $version)) {
  Write-Output "Opera $version is already installed. Skipping download and installation."
} else {
  Install-ChocolateyPackage @packageArgs
}
