$ErrorActionPreference = 'Stop'
$isoPackageName = 'veeam-backup-and-replication-iso'
$commonPath = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$filename = 'VeeamBackup&Replication_13.2.0.193_20261126.iso'
$installPath = Join-Path (Join-Path $commonPath $isoPackageName) $filename

$silentArgs = 'REBOOT=ReallySuppress ACCEPT_EULA=1 ACCEPT_LICENSING_POLICY=1 ACCEPT_THIRDPARTY_LICENSES=1 ACCEPT_REQUIRED_SOFTWARE=1 VM_BACKUP_WIZARD=1'
$pp = Get-PackageParameters
Invoke-PackageParameterValidation -Parameters $pp -Rules @{ port = 'TcpPort' }
if ($pp.ContainsKey('port')) {
  $silentArgs += ' REVERSE_PROXY_PORT={0}' -f [int]$pp.port
}

$packageArgs = @{
  PackageName    = $env:ChocolateyPackageName
  IsoFile        = $installPath
  SoftwareName   = 'Veeam Backup & Replication Reverse Proxy Service*'
  File           = 'Backup\Components\VeeamReverseProxy.msi'
  FileType       = 'msi'
  SilentArgs     = "$silentArgs /qn /norestart /l*v `"$env:TEMP\$env:ChocolateyPackageName.$env:ChocolateyPackageVersion.log`""
  ValidExitCodes = @(0, 1638, 1641, 3010)
  Destination    = $PSScriptRoot
}

Install-ChocolateyIsoInstallPackage @packageArgs

$patchLog = "$env:TEMP\$env:ChocolateyPackageName.$env:ChocolateyPackageVersion.patch.log"
$patchArgs = @{
  PackageName      = $packageArgs.PackageName
  IsoFile          = $installPath
  SettingsFile     = Get-ChocolateyIsoFile -IsoFile $installPath -FilePath 'Setup\VBRSettings.xml' -Destination $PSScriptRoot -DisableLogging
  SilentArgs       = "/qn /norestart /l*v `"$patchLog`""
  ExeSilentArgs    = "/silent /noreboot /log `"$patchLog`""
  ValidExitCodes   = $packageArgs.ValidExitCodes
  Destination      = $PSScriptRoot
  ProductName      = 'ReverseProxySvc'
  DisallowMsiPatch = $true
}

Install-VeeamIsoPatchIfNeeded @patchArgs | Out-Null
