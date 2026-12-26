Import-Module Chocolatey-AU

# Use the version and release notes from the Windows ISO.
. $PSScriptRoot\..\veeam-backup-and-replication-iso\update.ps1

function global:au_SearchReplace {
  @{
    "$($Latest.PackageName).nuspec" = @{
      '(^\s*<dependency id="veeam-backup-and-replication-(?:iso|catalog)" version=")[^"]*(".*$)' = "`${1}[$($Latest.Version)]`${2}"
      '(?i)(^\s*<releaseNotes>).*?(</releaseNotes>)' = "`${1}$($Latest.ReleaseNotes)`${2}"
    }
    'tools\chocolateyInstall.ps1' = @{
      "(^[$]filename\s*=\s*)(['`"].*['`"])" = "`$1'$($Latest.Filename)'"
    }
  }
}

Update-Package -ChecksumFor none
