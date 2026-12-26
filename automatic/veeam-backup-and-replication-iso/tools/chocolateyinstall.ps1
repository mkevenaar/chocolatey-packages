$ErrorActionPreference = 'Stop';
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url = 'https://download2.veeam.com/VBR/v13/VeeamBackup&Replication_13.2.0.193_20261126.iso'
$checksum = 'a5d5cf16d02899c4c3294eb881368f8c7ec09e9899ab5994d1a56d2853234ee3'
$checksumType = 'sha256'

$filename = 'VeeamBackup&Replication_13.2.0.193_20261126.iso'
$packagePath = $(Split-Path -parent $toolsDir)
$installPath = Join-Path $packagePath $filename

# Clean up ISO files from previous versions.
Get-ChildItem -LiteralPath $packagePath -Filter '*.iso' -File | Where-Object Name -NE $filename | ForEach-Object {
  Remove-Item -LiteralPath $_.FullName -ErrorAction SilentlyContinue
  if (Test-Path -LiteralPath $_.FullName) {
    Set-Content -LiteralPath "$($_.FullName).ignore" -Value ''
  }
}

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileFullPath  = $installPath
  url           = $url
  checksum      = $checksum
  checksumType  = $checksumType
}

Get-ChocolateyWebFile @packageArgs
