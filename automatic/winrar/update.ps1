Import-Module Chocolatey-AU

$releases = 'https://www.rarlab.com/download.htm'

function global:au_AfterUpdate {
    $pattern = "/winrar-x64-$($Latest.FileVersion)([a-z]*)\.exe$"
    $lines = foreach ($href in $Latest.Installers) {
        if ($href -match $pattern) {
            $locale = $Matches[1]
            if (!$locale) { $locale = 'en' }
            $url64 = [uri]::new([uri]$releases, $href).AbsoluteUri
            $checksum64 = Get-RemoteChecksum $url64
            "$locale|$url64|$checksum64"
        }
    }
    [System.IO.File]::WriteAllLines("$PSScriptRoot\tools\downloadInfo.csv", $lines)
}

function global:au_SearchReplace {
    @{
        'tools\chocolateyInstall.ps1' = @{
            "(^[$]url_version\s*=\s*)('.*')" = "`$1'$($Latest.FileVersion)'"
        }
     }

}

function global:au_GetLatest {
    $download_page = Invoke-WebRequest -Uri $releases -UseBasicParsing
    $installers = $download_page.Links.href | Where-Object { $_ -match '/winrar-x64-\d+[a-z]*\.exe$' } | Select-Object -Unique
    $english = $installers | Where-Object { $_ -match '/winrar-x64-\d+\.exe$' } | Select-Object -First 1
    if (!$english -or $english -notmatch '/winrar-x64-(\d+)(\d{2})\.exe$') {
        throw "Could not find a versioned English WinRAR x64 installer at $releases"
    }
    @{
        Version = "$($Matches[1]).$($Matches[2])"
        FileVersion = "$($Matches[1])$($Matches[2])"
        Installers = $installers
    }
}

update -ChecksumFor none
