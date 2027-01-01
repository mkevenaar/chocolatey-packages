Import-Module Chocolatey-AU
[string]$ReleasesUrl = 'https://www.intel.com/content/www/us/en/download/785597/intel-arc-graphics-windows.html'

$headers = @{
  "Accept"          = "*/*"
  "Accept-Language" = "en-US,en;q=0.9"
  "User-Agent"      = "curl/8.0.1"
}

$regexOptions = [System.Text.RegularExpressions.RegexOptions]::IgnoreCase -bor [System.Text.RegularExpressions.RegexOptions]::Singleline

function Get-RegexMatch {
  param(
    [string]$Content,
    [string]$Pattern,
    [string]$ErrorMessage
  )

  $match = [regex]::Match($Content, $Pattern, $regexOptions)
  if (-not $match.Success) { throw $ErrorMessage }
  $match
}

function global:au_SearchReplace {
  @{
    'tools\chocolateyInstall.ps1' = @{
      "(^[$]url64\s*=\s*)('.*')"          = "`$1'$($Latest.URL64)'"
      "(^[$]checksum64\s*=\s*)('.*')"       = "`$1'$($Latest.Checksum64)'"
      "(^[$]checksumType64\s*=\s*)('.*')" = "`$1'$($Latest.ChecksumType64)'"
    }

    "$($Latest.PackageName).nuspec" = @{
      "(\<releaseNotes\>).*?(\</releaseNotes\>)" = "`${1}$($Latest.ReleaseNotes)`$2"
    }
  }
}

function global:au_GetLatest {
  $downloadPage = Invoke-WebRequest -Uri $ReleasesUrl -UseBasicParsing -Headers $headers

  $versionMatch = Get-RegexMatch `
    -Content $downloadPage.Content `
    -Pattern '>\s*Version\s+(?<Version>\d+\.\d+\.(?<DriverVersion>\d+\.\d+))\b' `
    -ErrorMessage "Failed to locate the Intel Arc graphics driver version on '$ReleasesUrl'."

  $driverVersion = [regex]::Escape($versionMatch.Groups['DriverVersion'].Value)
  $downloadMatch = Get-RegexMatch `
    -Content $downloadPage.Content `
    -Pattern "https://downloadmirror\.intel\.com/(?<PackageNumber>\d+)/gfx_win_$driverVersion\.exe\b" `
    -ErrorMessage "Failed to locate the Intel Arc graphics driver download URL on '$ReleasesUrl'."

  # Intel publishes the checksum between the matching download title and its link.
  $downloadDetails = $downloadPage.Content.Substring(0, $downloadMatch.Index)
  $checksumMatch = Get-RegexMatch `
    -Content $downloadDetails `
    -Pattern "gfx_win_$driverVersion\s*<.*?SHA512:\s*</span>\s*(?<Checksum>[a-f0-9]{128})\b" `
    -ErrorMessage "Failed to locate the Intel Arc graphics driver SHA512 checksum on '$ReleasesUrl'."

  $packageNumber = $downloadMatch.Groups['PackageNumber'].Value
  $releaseNotesMatch = Get-RegexMatch `
    -Content $downloadPage.Content `
    -Pattern "https://downloadmirror\.intel\.com/$packageNumber/ReleaseNotes_+$driverVersion[^\x22'<>\s)]*\.pdf\b" `
    -ErrorMessage "Failed to locate the Intel Arc graphics driver release notes URL on '$ReleasesUrl'."

  @{
    URL64          = $downloadMatch.Value
    Checksum64     = $checksumMatch.Groups['Checksum'].Value
    ChecksumType64 = 'sha512'
    Version        = $versionMatch.Groups['Version'].Value
    ReleaseNotes   = $releaseNotesMatch.Value
  }
}

Update-Package -ChecksumFor none -NoCheckUrl
