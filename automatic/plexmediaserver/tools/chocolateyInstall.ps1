$ErrorActionPreference = 'Stop'

$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url64          = 'https://downloads.plex.tv/plex-media-server-new/1.43.6.11212-fa660d0cd/windows/PlexMediaServer-1.43.6.11212-fa660d0cd-x86_64.exe'
$checksum64     = '538d00b8cbffe734ce99c3c4423dbfeeca8498599bb853edd1ce10d7a143c762'
$checksumType64 = 'sha256'

if (-not [Environment]::Is64BitOperatingSystem -or $env:ChocolateyForceX86 -eq 'true') {
  throw 'Plex Media Server requires 64-bit Windows. Only the x64 installer is available.'
}

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  unzipLocation = $toolsDir
  fileType      = 'exe'
  url64bit      = $url64
  checksum64    = $checksum64
  checksumType64= $checksumType64
  softwareName  = 'plexmediaserver*'
  silentArgs    = '/quiet /VERYSILENT'
  validExitCodes= @(0)
}

$plexPath = $null
$plex = Get-Process -Name 'Plex Media Server' -ErrorAction SilentlyContinue
if ($plex) {
  if (@($plex).Count -gt 1 -or -not $plex.Path) {
    throw 'Close all Plex Media Server instances before installing.'
  }

  $plexPath = $plex.Path
  if (-not $plex.CloseMainWindow() -or -not $plex.WaitForExit(10000)) {
    Stop-Process -InputObject $plex -Force
    $plex.WaitForExit()
  }
}

try {
  Install-ChocolateyPackage @packageArgs
} finally {
  if ($plexPath -and -not (Get-Process -Name 'Plex Media Server' -ErrorAction SilentlyContinue)) {
    Start-Process -FilePath $plexPath
  }
}
