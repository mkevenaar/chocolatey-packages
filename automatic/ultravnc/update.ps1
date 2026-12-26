Import-Module Chocolatey-AU

$releases = 'https://uvnc.com/downloads/ultravnc.html'

$headers = @{
  Referer = 'https://uvnc.com/'
}

$options =
@{
  Headers = $headers
}

function global:au_BeforeUpdate { Get-RemoteFiles -NoSuffix -Purge }

function global:au_GetLatest {
  $versionPage = Invoke-WebRequest -Uri $releases -UseBasicParsing -ErrorAction Stop
  $versionMatch = [regex]::Match($versionPage.Content, '(?i)Latest release version:\s*UltraVNC\s+(\d+(?:\.\d+){2,3})\s*<')
  if (!$versionMatch.Success) { throw 'Unable to determine the latest stable UltraVNC version' }
  $version = $versionMatch.Groups[1].Value
  $versionShort = $version -replace '\.', ''

  # The uvnc.com download pages changed: the links are now
  # /all/summary/<id>-ultravnc-1-8-3-2-x64-installer.html, and the file is
  # behind a jDownloads agreement form. So take the installers from the
  # uvnc.eu folder listing instead. The folder is named for the release line
  # (1800 holds every 1.8.x build) or, for older releases, for the release
  # itself (1640 held 1.6.4.0). Try both.
  $versionParts = $version.Split('.')
  $folders = @("$($versionParts[0])$($versionParts[1])00", $versionShort.PadRight(4, '0')) | Select-Object -Unique

  $urls = @{}
  foreach ($folder in $folders) {
    $folderUrl = "https://uvnc.eu/download/$folder/"
    try {
      $listing = Invoke-WebRequest -Uri $folderUrl -UseBasicParsing -ErrorAction Stop
    } catch {
      continue
    }
    foreach ($architecture in @('x86', 'x64')) {
      $fileName = "UltraVNC_${versionShort}_${architecture}_Setup.exe"
      if (!$urls[$architecture] -and ($listing.Links.href -contains $fileName)) {
        $urls[$architecture] = "$folderUrl$fileName"
      }
    }
    if ($urls.x86 -and $urls.x64) { break }
  }
  if (!$urls.x86 -or !$urls.x64) {
    throw "Unable to find the UltraVNC $version installers under https://uvnc.eu/download/ (tried $($folders -join ', '))"
  }

  # Retain the package's historical version format (for example, 1.2.3.4 -> 1.2340).
  $major, $minor = $version -split '\.', 2
  $packageVersion = '{0}.{1}' -f $major, ($minor.Replace('.', '').PadRight(4, '0'))

  return @{
    URL32 = $urls.x86
    URL64 = $urls.x64
    Version = $packageVersion
    FileType = 'exe'
    Options = $options
  }
}

function global:au_SearchReplace {
  return @{
    ".\tools\chocolateyInstall.ps1" = @{
      "(?i)(^\s*file\s*=\s*`"[$]toolsDir\\).*"   = "`${1}$($Latest.FileName32)`""
      "(?i)(^\s*file64\s*=\s*`"[$]toolsDir\\).*" = "`${1}$($Latest.FileName64)`""
    }
    ".\legal\VERIFICATION.txt" = @{
      "(?i)(listed on\s*)\<.*\>" = "`${1}<$releases>"
      "(?i)(32-Bit.+)\<.*\>"     = "`${1}<$($Latest.URL32)>"
      "(?i)(64-Bit.+)\<.*\>"     = "`${1}<$($Latest.URL64)>"
      "(?i)(checksum type:).*"   = "`${1} $($Latest.ChecksumType32)"
      "(?i)(checksum32:).*"      = "`${1} $($Latest.Checksum32)"
      "(?i)(checksum64:).*"      = "`${1} $($Latest.Checksum64)"
    }
  }
}

if ($MyInvocation.InvocationName -ne '.') {
  update -ChecksumFor None
}
