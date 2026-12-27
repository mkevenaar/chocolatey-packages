Import-Module Chocolatey-AU

$timestamp = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()

$feed_url = 'https://plex.tv/pms/downloads/5.json?_=' + $timestamp

function global:au_SearchReplace {
  @{
    'tools\chocolateyInstall.ps1' = @{
      "(^[$]url64\s*=\s*)('.*')"          = "`$1'$($Latest.URL64)'"
      "(^[$]checksum64\s*=\s*)('.*')"     = "`$1'$($Latest.Checksum64)'"
      "(^[$]checksumType64\s*=\s*)('.*')" = "`$1'$($Latest.ChecksumType64)'"
    }
  }
}

function global:au_BeforeUpdate {
  $Latest.ChecksumType64 = 'sha256'
  $Latest.Checksum64 = Get-RemoteChecksum -Url $Latest.URL64 -Algorithm $Latest.ChecksumType64
}

function global:au_GetLatest {
  $json = Invoke-RestMethod -Uri $feed_url -ErrorAction Stop

  $version = $json.computer.windows.version
  $version = Get-Version($version)
  $version.prerelease = $null

  $url64 = ($json.computer.windows.releases | Where-Object -Property build -eq windows-x86_64).url
  if (-not $url64) {
    throw 'The Plex release feed does not contain a Windows x64 installer URL.'
  }

  return @{
    URL64   = $url64
    Version = $version
  }
}

Update-Package -ChecksumFor none
