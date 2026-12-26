$ErrorActionPreference = 'Stop'
$isoPackageName = 'veeam-backup-and-replication-iso'
$commonPath = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$filename = 'VeeamBackup&Replication_13.2.0.193_20261126.iso'
$installPath = Join-Path (Join-Path $commonPath $isoPackageName) $filename

$pp = Get-PackageParameters
$rules = @{
  installDir          = 'Path'
  licenseFile         = 'Path'
  licenseAutoUpdate   = 'Boolean'
  username            = 'String'
  password            = 'String'
  sqlEngine           = 'ZeroOrOne'
  sqlServer           = 'String'
  sqlDatabase         = 'String'
  sqlAuthentication   = 'Boolean'
  sqlUsername         = 'String'
  sqlPassword         = 'String'
  servicePort         = 'TcpPort'
  httpPort            = 'TcpPort'
  httpsPort           = 'TcpPort'
  restHttpPort        = 'TcpPort'
  restHttpsPort       = 'TcpPort'
  thumbprint          = 'String'
  checkUpdates        = 'Boolean'
  configureSchannel   = 'Boolean'
}
$dependencies = @(
  @{ Parameter = 'sqlEngine'; Requires = @('sqlServer') }
  @{ Parameter = 'sqlAuthentication'; Value = '1'; Requires = @('sqlUsername', 'sqlPassword') }
  @{ Parameter = 'sqlUsername'; Requires = @('sqlPassword') }
  @{ Parameter = 'sqlPassword'; Requires = @('sqlUsername') }
  @{ Parameter = 'username'; Requires = @('password') }
  @{ Parameter = 'password'; Requires = @('username') }
)
Invoke-PackageParameterValidation -Parameters $pp -Rules $rules -Dependencies $dependencies

if ($pp.licenseFile -and -not (Test-Path -LiteralPath $pp.licenseFile -PathType Leaf)) {
  throw "Package parameter '/licenseFile' must point to an existing license file."
}
if ($pp.sqlUsername -and -not $pp.ContainsKey('sqlAuthentication')) {
  $pp.sqlAuthentication = '1'
}

$properties = [ordered]@{
  installDir        = 'INSTALLDIR'
  licenseFile       = 'VBREM_LICENSE_FILE'
  licenseAutoUpdate = 'VBREM_LICENSE_AUTOUPDATE'
  password          = 'VBREM_SERVICE_PASSWORD'
  sqlEngine         = 'VBREM_SQLSERVER_ENGINE'
  sqlServer         = 'VBREM_SQLSERVER_SERVER'
  sqlDatabase       = 'VBREM_SQLSERVER_DATABASE'
  sqlAuthentication = 'VBREM_SQLSERVER_AUTHENTICATION'
  sqlUsername       = 'VBREM_SQLSERVER_USERNAME'
  sqlPassword       = 'VBREM_SQLSERVER_PASSWORD'
  servicePort       = 'VBREM_SERVICE_PORT'
  httpPort          = 'VBREM_TCPPORT'
  httpsPort         = 'VBREM_SSLPORT'
  restHttpPort      = 'VBREM_RESTAPISVC_PORT'
  restHttpsPort     = 'VBREM_RESTAPISVC_SSLPORT'
  thumbprint        = 'VBREM_THUMBPRINT'
  checkUpdates      = 'VBREM_CHECK_UPDATES'
  configureSchannel = 'VBREM_CONFIG_SCHANNEL'
}
$silentArgs = New-Object System.Collections.Generic.List[string]
Add-SilentArgument -Buffer $silentArgs -Value 'ACCEPT_EULA=1 ACCEPT_LICENSING_POLICY=1 ACCEPT_THIRDPARTY_LICENSES=1 ACCEPT_REQUIRED_SOFTWARE=1 VM_BACKUP_WIZARD=1 REBOOT=ReallySuppress'
foreach ($name in $properties.Keys) {
  if ($pp.ContainsKey($name)) {
    Add-SilentArgument -Buffer $silentArgs -Value ('{0}="{1}"' -f $properties[$name], ($pp[$name] -replace '"', '""'))
  }
}

if ($pp.username) {
  $serviceUser = $pp.username
  if ($serviceUser -notmatch '[\\@]') {
    $serviceUser = "$env:COMPUTERNAME\$serviceUser"
  }
  Add-SilentArgument -Buffer $silentArgs -Value ('VBREM_SERVICE_ACCOUNT_TYPE=2 VBREM_SERVICE_USER="{0}"' -f ($serviceUser -replace '"', '""'))
}

$packageArgs = @{
  PackageName    = $env:ChocolateyPackageName
  IsoFile        = $installPath
  SoftwareName   = 'Veeam Backup Enterprise Manager*'
  File           = 'EnterpriseManager\BackupWeb_x64.msi'
  FileType       = 'msi'
  SilentArgs     = "$($silentArgs -join ' ') /qn /norestart /l*v `"$env:TEMP\$env:ChocolateyPackageName.$env:ChocolateyPackageVersion.log`""
  ValidExitCodes = @(0, 1638, 1641, 3010)
  Destination    = $PSScriptRoot
}

Install-ChocolateyIsoInstallPackage @packageArgs

$patchLog = "$env:TEMP\$env:ChocolateyPackageName.$env:ChocolateyPackageVersion.patch.log"
$patchArgs = @{
  PackageName      = $packageArgs.PackageName
  IsoFile          = $installPath
  SettingsFile     = Get-ChocolateyIsoFile -IsoFile $installPath -FilePath 'Setup\EMSettings.xml' -Destination $PSScriptRoot -DisableLogging
  SilentArgs       = "/qn /norestart /l*v `"$patchLog`""
  ExeSilentArgs    = "/silent /noreboot /log `"$patchLog`""
  ValidExitCodes   = $packageArgs.ValidExitCodes
  Destination      = $PSScriptRoot
  ProductName      = 'BackupWeb'
  DisallowMsiPatch = $true
}

Install-VeeamIsoPatchIfNeeded @patchArgs | Out-Null
