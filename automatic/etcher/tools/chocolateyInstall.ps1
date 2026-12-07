$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'exe'
  url           = 'https://github.com/balena-io/etcher/releases/download/v2.1.12/Etcher-2.1.12.Setup.exe'
  checksum      = '6d05593b1b08ae886ff85c4bb70db494d7c628538b18aecd54a436fcb19c078e'
  checksumType  = 'sha256'
  silentArgs    = '/S'
  softwareName  = 'etcher*'
  validExitCodes= @(0)
}

Install-ChocolateyPackage @packageArgs
