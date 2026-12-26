$ErrorActionPreference = 'Stop'
$isoPackageName = 'veeam-backup-and-replication-iso'
$commonPath = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$filename = 'VeeamBackup&Replication_13.2.0.193_20261126.iso'
$installPath = Join-Path (Join-Path $commonPath $isoPackageName) $filename

$settingsFile = Get-ChocolateyIsoFile -IsoFile $installPath -FilePath 'Setup\VbrConsoleSettings.xml' -Destination $PSScriptRoot -DisableLogging
[xml]$settings = Get-Content -LiteralPath $settingsFile -Raw
$msiPaths = $settings.SelectNodes('/settings/product[starts-with(@name, "OpenSsl_")]/msi/path[@arch="x64"]')
if ($msiPaths.Count -ne 1) {
  throw "Expected one x64 OpenSSL FIPS redistributable in '$settingsFile'."
}
$msiPath = $msiPaths[0].GetAttribute('value')
if ($msiPath -notmatch '^Packages\\OpenSSL_FIPS_Redistributable_[\d.]+_x64\.msi$') {
  throw "Unexpected OpenSSL FIPS MSI path '$msiPath'."
}
$productName = $msiPaths[0].ParentNode.ParentNode.GetAttribute('name')

$silentArgs = 'REBOOT=ReallySuppress ACCEPT_EULA=1 ACCEPT_LICENSING_POLICY=1 ACCEPT_THIRDPARTY_LICENSES=1 ACCEPT_REQUIRED_SOFTWARE=1 VM_BACKUP_WIZARD=1'
$packageArgs = @{
  PackageName    = $env:ChocolateyPackageName
  IsoFile        = $installPath
  SoftwareName   = 'OpenSSL FIPS Redistributable*'
  File           = $msiPath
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
  SettingsFile     = $settingsFile
  SilentArgs       = "/qn /norestart /l*v `"$patchLog`""
  ExeSilentArgs    = "/silent /noreboot /log `"$patchLog`""
  ValidExitCodes   = $packageArgs.ValidExitCodes
  Destination      = $PSScriptRoot
  ProductName      = $productName
  DisallowMsiPatch = $true
}

Install-VeeamIsoPatchIfNeeded @patchArgs | Out-Null
