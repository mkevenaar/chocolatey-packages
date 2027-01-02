Import-Module Chocolatey-AU

$releases = 'https://uvnc.com/downloads/ultravnc.html'

$headers = @{
  Referer = 'https://uvnc.com/'
}

$options =
@{
  Headers = $headers
}

function global:au_BeforeUpdate {
  Get-RemoteFiles -NoSuffix -Purge
  if ($Latest.Checksum32 -ne $Latest.ExpectedHash32 -or $Latest.Checksum64 -ne $Latest.ExpectedHash64) {
    throw 'Downloaded UltraVNC installers do not match the SHA256 hashes on the release page'
  }
}

function global:au_GetLatest {
  $versionPage = Invoke-WebRequest -Uri $releases -UseBasicParsing -ErrorAction Stop
  $versionMatch = [regex]::Match($versionPage.Content, '(?i)Latest release version:\s*UltraVNC\s+(\d+(?:\.\d+){2,3})\s*<')
  if (!$versionMatch.Success) { throw 'Unable to determine the latest stable UltraVNC version' }
  $version = $versionMatch.Groups[1].Value
  $versionShort = $version -replace '\.', ''

  $releaseLinks = @($versionPage.Links | Where-Object {
    $_.href -match '/downloads/ultravnc/[^/]+\.html$' -and
    [Net.WebUtility]::HtmlDecode(($_.outerHTML -replace '<[^>]+>', '')).Trim() -eq "UltraVNC $version"
  } | Select-Object -ExpandProperty href -Unique)
  if ($releaseLinks.Count -ne 1) { throw "Expected one release page for UltraVNC $version; found $($releaseLinks.Count)" }
  $releaseUrl = [uri]::new([uri]$releases, $releaseLinks[0])
  $releasePage = Invoke-WebRequest -Uri $releaseUrl -UseBasicParsing -ErrorAction Stop

  # UltraVNC groups downloads by major and minor version, e.g. 1.8 under 1800.
  $directory = $versionShort.Substring(0, 2) + '00'
  $urls = @{}
  $hashes = @{}
  foreach ($architecture in @('x86', 'x64')) {
    $fileName = "UltraVNC_${versionShort}_${architecture}_Setup.exe"
    $pattern = '(?i)SHA256 hash of\s+' + [regex]::Escape($fileName) + ':\s*<br\s*/?>\s*([a-f0-9]{64})\b'
    $hashMatches = [regex]::Matches($releasePage.Content, $pattern)
    if ($hashMatches.Count -ne 1) { throw "Expected one SHA256 hash for $fileName; found $($hashMatches.Count)" }
    $hashes[$architecture] = $hashMatches[0].Groups[1].Value
    $urls[$architecture] = "https://uvnc.eu/download/$directory/$fileName"
  }

  # Retain the package's historical version format (for example, 1.2.3.4 -> 1.2340).
  $major, $minor = $version -split '\.', 2
  $packageVersion = '{0}.{1}' -f $major, ($minor.Replace('.', '').PadRight(4, '0'))

  return @{
    URL32 = $urls.x86
    URL64 = $urls.x64
    ExpectedHash32 = $hashes.x86
    ExpectedHash64 = $hashes.x64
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
