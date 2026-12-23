$ErrorActionPreference = 'Stop'
$toolsPath = (Split-Path -Parent $MyInvocation.MyCommand.Definition)
. "$toolsPath\helpers.ps1"

$pp = Get-PackageParameters

$parameters += if ($pp.NoDesktopShortcut)     { " /desktopshortcut 0"; Write-Host "Desktop shortcut won't be created" }
$parameters += if ($pp.NoTaskbarShortcut)     { " /pintotaskbar 0"; Write-Host "Opera won't be pinned to taskbar" }

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url            = 'https://get.geo.opera.com/pub/opera-developer/144.0.6123.0/win/Opera_Developer_144.0.6123.0_Setup.exe'
  url64          = 'https://get.geo.opera.com/pub/opera-developer/144.0.6123.0/win/Opera_Developer_144.0.6123.0_Setup_x64.exe'
  checksum       = 'fc45b3b0661fd1bc3104ee8e47398ab409979e1efb3e8dafc78fbafcd0fc8fdc'
  checksum64     = '57761c52a45ff83d5bc21574cb9eae515fd3537c3628dd39dc6a8cbbb1f819bc'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  silentArgs     = '/install /silent /launchopera 0 /setdefaultbrowser 0' + $parameters
  validExitCodes = @(0)
}

$version = '144.0.6123.0'
if (!$Env:ChocolateyForce -and (IsVersionAlreadyInstalled $version)) {
  Write-Output "Opera $version is already installed. Skipping download and installation."
} else {
  Install-ChocolateyPackage @packageArgs
}
