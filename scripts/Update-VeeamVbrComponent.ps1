Import-Module Chocolatey-AU

. $PSScriptRoot\..\automatic\veeam-backup-and-replication-iso\update.ps1

function global:au_SearchReplace {
  @{
    "$($Latest.PackageName).nuspec" = @{
      '(^\s*<dependency id="(?:veeam-backup-and-replication-|veeam-explorer-for-)[^"]+" version=")\[[^"]+\](".*$)' = "`${1}[$($Latest.Version)]`${2}"
      '(^\s*<releaseNotes>).*?(</releaseNotes>)' = "`${1}$($Latest.ReleaseNotes)`${2}"
    }
    'tools\chocolateyInstall.ps1' = @{
      "(^[$]filename\s*=\s*)('.*')" = "`$1'$($Latest.Filename)'"
    }
  }
}

# Component MSIs use the ISO already downloaded by the ISO package.
function global:au_BeforeUpdate { }
