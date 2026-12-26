Import-Module Chocolatey-AU

$buildHistory = 'https://www.veeam.com/kb2680'
$releaseNotesFeed = 'https://www.veeam.com/services/veeam/technical-documents?resourceType=resourcetype:techdoc/releasenotes&productId=8'
$productName = 'Veeam Backup & Replication'
$userAgent = 'Chocolatey-AU/1.0 (+https://chocolatey.org)'

function global:au_SearchReplace {
  @{
    'tools\chocolateyInstall.ps1' = @{
      "(^[$]filename\s*=\s*)('.*')"     = "`$1'$($Latest.Filename)'"
      "(^[$]url\s*=\s*)('.*')"          = "`$1'$($Latest.URL32)'"
      "(^[$]checksum\s*=\s*)('.*')"     = "`$1'$($Latest.Checksum32)'"
      "(^[$]checksumType\s*=\s*)('.*')" = "`$1'$($Latest.ChecksumType32)'"
    }
    "$($Latest.PackageName).nuspec" = @{
      "(?i)(^\s*\<releaseNotes\>).*(\<\/releaseNotes\>)" = "`${1}$($Latest.ReleaseNotes)`${2}"
    }
  }
}

function Invoke-VeeamWebRequest {
  param([string] $Uri)

  Invoke-WebRequest -Uri $Uri -UseBasicParsing -DisableKeepAlive -UserAgent $userAgent -ErrorAction Stop
}

function Get-HtmlText {
  param([string] $Html)

  $text = [System.Net.WebUtility]::HtmlDecode(($Html -replace '<[^>]+>', ' '))
  return ($text -replace '\s+', ' ').Trim()
}

function Get-VeeamKbUrl {
  param([string] $Html)

  $link = [regex]::Match($Html, '(?i)<a\b[^>]*\bhref\s*=\s*["''](?<url>[^"'']*/kb\d+)["'']')
  if ($link.Success) {
    return [uri]::new([uri]$buildHistory, $link.Groups['url'].Value).AbsoluteUri
  }
}

function Get-VeeamLatestRelease {
  $buildHistoryPage = Invoke-VeeamWebRequest $buildHistory
  $productPattern = [regex]::Escape($productName)
  $sectionUrl = $null

  foreach ($row in [regex]::Matches($buildHistoryPage.Content, '(?is)<tr\b[^>]*>.*?</tr>')) {
    $cells = [regex]::Matches($row.Value, '(?is)<td\b[^>]*>(?<content>.*?)</td>')
    if ($cells.Count -eq 1 -and (Get-HtmlText $cells[0].Groups['content'].Value) -match "^$productPattern\s+\d+\s+Releases$") {
      $sectionUrl = Get-VeeamKbUrl $row.Value
    }

    if ($cells.Count -ne 4) {
      continue
    }

    $name = Get-HtmlText $cells[0].Groups['content'].Value
    $version = Get-HtmlText $cells[1].Groups['content'].Value
    if ($name -notmatch "^$productPattern\s+\d" -or $name -match '\b(?:Appliance|RTM)\b' -or $version -notmatch '^\d+(?:\.\d+){3}$') {
      continue
    }

    $historyUrl = Get-VeeamKbUrl $row.Value
    if (-not $historyUrl) {
      $historyUrl = $sectionUrl
    }

    if (-not $historyUrl) {
      throw "Unable to find a release-history KB article for $productName $version in $buildHistory."
    }

    return @{ Version = $version; HistoryUrl = $historyUrl }
  }

  throw "Unable to find a Windows release of $productName in $buildHistory."
}

function Get-VeeamIso {
  param(
    [string] $Version,
    [string] $HistoryUrl
  )

  $historyPage = Invoke-VeeamWebRequest $HistoryUrl
  $isoPattern = "^VeeamBackup&Replication_$([regex]::Escape($Version))(?:_\d{8})?\.iso\b"

  # Veeam lists repacks before the original release in its ISO history.
  foreach ($cell in [regex]::Matches($historyPage.Content, '(?is)<td\b[^>]*>(?<content>.*?)</td>')) {
    $text = Get-HtmlText $cell.Groups['content'].Value
    $filename = [regex]::Match($text, $isoPattern, 'IgnoreCase')
    if (-not $filename.Success) {
      continue
    }

    $checksum = [regex]::Match($text, '(?i)\bSHA-?256\s*:\s*(?<value>[a-f0-9]{64})\b')
    if (-not $checksum.Success) {
      throw "Unable to find the SHA-256 for $($filename.Value) in $HistoryUrl."
    }

    return @{
      Filename = $filename.Value
      Checksum = $checksum.Groups['value'].Value.ToLowerInvariant()
    }
  }

  throw "Unable to find a Windows ISO for $productName $Version in $HistoryUrl."
}

function global:au_GetLatest {
  $ProgressPreference = 'SilentlyContinue'

  $release = Get-VeeamLatestRelease
  $version = Get-Version $release.Version
  $iso = Get-VeeamIso -Version $release.Version -HistoryUrl $release.HistoryUrl
  $releaseNotesPage = (Invoke-VeeamWebRequest $releaseNotesFeed).Content | ConvertFrom-Json
  $releaseNotesLinks = $releaseNotesPage.payload.products[0].documentGroups[0].documents[0].links
  $releaseNotes = if ($releaseNotesLinks.pdf) { $releaseNotesLinks.pdf } else { $releaseNotesLinks.html }
  if (-not $releaseNotes) {
    throw "Unable to find release notes for $productName in $releaseNotesFeed."
  }

  return @{
    Filename       = $iso.Filename
    URL32          = "https://download2.veeam.com/VBR/v$($version.ToString(1))/$($iso.Filename)"
    Version        = $version
    Checksum32     = $iso.Checksum
    ChecksumType32 = 'sha256'
    ReleaseNotes   = [System.Security.SecurityElement]::Escape($releaseNotes)
    Options        = @{ Headers = @{ 'User-Agent' = $userAgent } }
  }
}

if ($MyInvocation.InvocationName -ne '.') {
  Update-Package -ChecksumFor none
}
