Import-Module Chocolatey-AU

$feed_url = 'https://plexamp.plex.tv/plexamp.plex.tv/desktop/latest.yml'

$releases = 'https://www.plex.tv/plexamp/'

function name4url($url) {
  if ($FileNameBase) { return $FileNameBase }
  $res = $url -split '/' | Select-Object -Last 1
  $res -replace '\.[^.]+$'
}

function global:au_BeforeUpdate {
  $ext = $Latest.FileType
  $toolsPath = Resolve-Path tools
  $NoSuffix = $true
  $Algorithm = 'sha256'

  $CurrentProgressPreference = $ProgressPreference
  $ProgressPreference = 'SilentlyContinue'

  Write-Host 'Purging' $ext
  $purgePath = "$toolsPath{0}*.$ext" -f [IO.Path]::DirectorySeparatorChar
  Remove-Item -Force $purgePath -ea ignore
  try {
    if ($Latest.Url64) {
      $base_name = name4url $Latest.Url64
      $file_name = "{0}{2}.{1}" -f $base_name, $ext, $(if ($NoSuffix) { '' } else { '_x64' })
      $file_name = [uri]::UnescapeDataString($file_name)
      $file_path = Join-Path $toolsPath $file_name

      Write-Host "Downloading to $file_name -" $Latest.Url64
      Invoke-WebRequest -Uri $Latest.URL64 -OutFile $file_path
      $global:Latest.Checksum64 = Get-FileHash $file_path -Algorithm $Algorithm | ForEach-Object Hash
      $global:Latest.ChecksumType64 = $Algorithm
      $global:Latest.FileName64 = $file_name
    }
  }
  catch {
    throw $_
  }
  finally {
    $ProgressPreference = $CurrentProgressPreference
  }
}

function global:au_SearchReplace {
  @{
    'tools\chocolateyInstall.ps1' = @{
      "(?i)(^\s*file64\s*=\s*`"[$]toolsDir\\).*" = "`${1}$($Latest.FileName64)`""
    }
    ".\legal\VERIFICATION.txt"    = @{
      "(?i)(listed on\s*)\<.*\>" = "`${1}<$releases>"
      "(?i)(64-Bit.+)\<.*\>"     = "`${1}<$($Latest.URL64)>"
      "(?i)(checksum type:).*"   = "`${1} $($Latest.ChecksumType64)"
      "(?i)(checksum64:).*"      = "`${1} $($Latest.Checksum64)"
    }
  }
}

function global:au_GetLatest {
  $manifest = (Invoke-WebRequest -Uri $feed_url -UseBasicParsing).Content
  if ($manifest -is [byte[]]) {
    $manifest = [Text.Encoding]::UTF8.GetString($manifest)
  }

  if ($manifest -notmatch '(?m)^version: (\d+\.\d+\.\d+)[ \t]*\r?$') {
    throw "Missing or invalid Plexamp Windows version in $feed_url"
  }
  $version = $Matches[1]
  if ($manifest -notmatch "(?m)^path: (Plexamp Setup $([regex]::Escape($version))\.exe)[ \t]*\r?$") {
    throw "Missing Plexamp Windows installer for version $version in $feed_url"
  }

  return @{
    URL64    = [uri]::new([uri]$feed_url, $Matches[1]).AbsoluteUri
    Version  = Get-Version $version
    FileType = 'exe'
  }
}


if ($MyInvocation.InvocationName -ne '.') {
  update -ChecksumFor None
}
