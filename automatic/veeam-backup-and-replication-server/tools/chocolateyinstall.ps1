$ErrorActionPreference = 'Stop'
$isoPackageName = 'veeam-backup-and-replication-iso'
$commonPath = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$filename = 'VeeamBackup&Replication_13.2.0.193_20261126.iso'
$installPath = Join-Path (Join-Path $commonPath $isoPackageName) $filename
if (-not (Test-Path -LiteralPath $installPath -PathType Leaf)) {
  throw "Unable to locate '$installPath'. Ensure dependency '$isoPackageName' is installed."
}

$pp = Get-PackageParameters
$rules = @{
  installDir          = 'Path'
  licenseFile         = 'String'
  licenseAutoUpdate   = 'Boolean'
  backupPort          = 'TcpPort'
  restServicePort     = 'TcpPort'
  reverseProxyPort    = 'TcpPort'
  sqlEngine           = 'ZeroOrOne'
  sqlServer           = 'String'
  sqlDatabase         = 'String'
  sqlAuthentication   = 'Boolean'
  sqlUsername         = 'String'
  sqlPassword         = 'String'
  username            = 'String'
  password            = 'String'
  create              = 'Boolean'
  checkUpdates        = 'Boolean'
}
$dependencies = @(
  @{ Parameter = 'sqlEngine'; Requires = @('sqlServer') }
  @{ Parameter = 'sqlAuthentication'; Value = '1'; Requires = @('sqlUsername', 'sqlPassword') }
  @{ Parameter = 'sqlUsername'; Requires = @('sqlPassword') }
  @{ Parameter = 'sqlPassword'; Requires = @('sqlUsername') }
  @{ Parameter = 'username'; Requires = @('password') }
  @{ Parameter = 'password'; Requires = @('username') }
  @{
    Parameter = 'create'
    Value     = '1'
    Requires  = @('username', 'password')
    Rules     = @{ username = 'UnqualifiedUsername' }
  }
)
Invoke-PackageParameterValidation -Parameters $pp -Rules $rules -Dependencies $dependencies

foreach ($legacySetting in 'nfsDatastoreLocation', 'mountserverPort') {
  if ($pp.ContainsKey($legacySetting)) {
    Write-Warning "Configure '/$legacySetting' in Veeam after installation."
  }
}
if ($pp.licenseFile -and $pp.licenseFile -ne '0' -and -not (Test-Path -LiteralPath $pp.licenseFile -PathType Leaf)) {
  throw "Package parameter '/licenseFile' must point to an existing license file or be 0."
}
if ($pp.sqlServer -and -not $pp.ContainsKey('sqlEngine')) {
  $pp.sqlEngine = '0'
}
if ($pp.sqlUsername -and -not $pp.ContainsKey('sqlAuthentication')) {
  $pp.sqlAuthentication = '1'
}

$properties = [ordered]@{
  installDir        = 'INSTALLDIR'
  licenseFile       = 'VBR_LICENSE_FILE'
  licenseAutoUpdate = 'VBR_LICENSE_AUTOUPDATE'
  backupPort        = 'VBR_SERVICE_PORT'
  restServicePort   = 'VBR_RESTSERVICE_PORT'
  reverseProxyPort  = 'VBR_REVERSE_PROXY_PORT'
  sqlEngine         = 'VBR_SQLSERVER_ENGINE'
  sqlServer         = 'VBR_SQLSERVER_SERVER'
  sqlDatabase       = 'VBR_SQLSERVER_DATABASE'
  sqlAuthentication = 'VBR_SQLSERVER_AUTHENTICATION'
  sqlUsername       = 'VBR_SQLSERVER_USERNAME'
  sqlPassword       = 'VBR_SQLSERVER_PASSWORD'
  password          = 'VBR_SERVICE_PASSWORD'
  checkUpdates      = 'VBR_CHECK_UPDATES'
}
$silentArgs = New-Object System.Collections.Generic.List[string]
Add-SilentArgument -Buffer $silentArgs -Value 'ACCEPT_EULA=1 ACCEPT_LICENSING_POLICY=1 ACCEPT_THIRDPARTY_LICENSES=1 ACCEPT_REQUIRED_SOFTWARE=1 VM_BACKUP_WIZARD=1 VBR_AUTO_UPGRADE=1 REBOOT=ReallySuppress'
foreach ($name in $properties.Keys) {
  if ($pp.ContainsKey($name)) {
    Add-SilentArgument -Buffer $silentArgs -Value ('{0}="{1}"' -f $properties[$name], ($pp[$name] -replace '"', '""'))
  }
}

if ($pp.username) {
  $serviceUser = $pp.username
  if ($pp.create -eq '1') {
    if (Get-LocalUser -Name $serviceUser -ErrorAction SilentlyContinue) {
      Write-Warning 'The local user already exists.'
    }
    else {
      $password = ConvertTo-SecureString -String $pp.password -AsPlainText -Force
      $localUser = New-LocalUser -Name $serviceUser -Password $password -PasswordNeverExpires
      Add-LocalGroupMember -SID 'S-1-5-32-544' -Member $localUser
    }
  }
  if ($serviceUser -notmatch '[\\@]') {
    $serviceUser = "$env:COMPUTERNAME\$serviceUser"
  }
  Add-SilentArgument -Buffer $silentArgs -Value ('VBR_SERVICE_ACCOUNT_TYPE=2 VBR_SERVICE_USER="{0}"' -f ($serviceUser -replace '"', '""'))
}

$packageArgs = @{
  PackageName    = $env:ChocolateyPackageName
  IsoFile        = $installPath
  SoftwareName   = 'Veeam Backup & Replication Server*'
  File           = 'Backup\Server.x64.msi'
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
  SettingsFile     = Get-ChocolateyIsoFile -IsoFile $installPath -FilePath 'Setup\VBRSettings.xml' -Destination $PSScriptRoot -DisableLogging
  SilentArgs       = "/qn /norestart /l*v `"$patchLog`""
  ExeSilentArgs    = "VBR_AUTO_UPGRADE=1 /silent /noreboot /log `"$patchLog`""
  ValidExitCodes   = $packageArgs.ValidExitCodes
  Destination      = $PSScriptRoot
  ProductName      = 'BackupSrv'
  DisallowMsiPatch = $true
}

Install-VeeamIsoPatchIfNeeded @patchArgs | Out-Null
