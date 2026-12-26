$ErrorActionPreference = 'Stop'
$toolsDir = $PSScriptRoot

$isoPackageName = 'veeam-backup-and-replication-iso'
$commonPath = Split-Path -Parent (Split-Path -Parent $toolsDir)
$isoPackagePath = Join-Path $commonPath $isoPackageName
$filename = 'VeeamBackup&Replication_13.2.0.193_20261126.iso'
$installPath = Join-Path $isoPackagePath $filename
if (-not (Test-Path -LiteralPath $installPath -PathType Leaf)) {
  throw "Unable to locate '$installPath'. Ensure dependency '$isoPackageName' is installed."
}

$pp = Get-PackageParameters
$parameterValidationRules = @{
  catalogLocation = 'Path'
  port            = 'TcpPort'
  username        = 'String'
  password        = 'String'
  create          = 'Boolean'
}
$parameterDependencies = @(
  @{ Parameter = 'username'; Requires = @('password') }
  @{ Parameter = 'password'; Requires = @('username') }
  @{
    Parameter = 'create'
    Value     = '1'
    Requires  = @('username', 'password')
    Rules     = @{ username = 'UnqualifiedUsername' }
  }
)
Invoke-PackageParameterValidation -Parameters $pp -Rules $parameterValidationRules -Dependencies $parameterDependencies

$silentArgs = New-Object System.Collections.Generic.List[string]
$serviceUser = $null
$serviceAccountType = '1'

if ($pp.username) {
  $serviceAccountType = '2'
  $serviceUser = $pp.username
  if ($serviceUser -notmatch '[\\@]') {
    $serviceUser = "$env:COMPUTERNAME\$serviceUser"
  }
}

if ($pp.catalogLocation) {
  if (-not (Test-Path -LiteralPath $pp.catalogLocation -PathType Container)) {
    New-Item -ItemType Directory -Path $pp.catalogLocation -Force | Out-Null
  }
  Add-SilentArgument -Buffer $silentArgs -Value ('VM_CATALOGPATH="{0}"' -f $pp.catalogLocation)
}
if ($pp.ContainsKey('port')) {
  Add-SilentArgument -Buffer $silentArgs -Value ('VBRC_SERVICE_PORT={0}' -f [int]$pp.port)
}

if ($pp.create -eq '1') {
  if (Get-LocalUser -Name $pp.username -ErrorAction SilentlyContinue) {
    Write-Warning 'The local user already exists.'
  }
  else {
    $password = ConvertTo-SecureString -String $pp.password -AsPlainText -Force
    $localUser = New-LocalUser -Name $pp.username -Password $password -PasswordNeverExpires
    Add-LocalGroupMember -SID 'S-1-5-32-544' -Member $localUser
  }
}

Add-SilentArgument -Buffer $silentArgs -Value "VBRC_SERVICE_ACCOUNT_TYPE=$serviceAccountType"
if ($serviceUser) {
  Add-SilentArgument -Buffer $silentArgs -Value ('VBRC_SERVICE_USER="{0}"' -f $serviceUser)
}
if ($pp.password) {
  Add-SilentArgument -Buffer $silentArgs -Value ('VBRC_SERVICE_PASSWORD="{0}"' -f $pp.password)
}

Add-SilentArgument -Buffer $silentArgs -Value 'ACCEPT_EULA=1'
Add-SilentArgument -Buffer $silentArgs -Value 'ACCEPT_LICENSING_POLICY=1'
Add-SilentArgument -Buffer $silentArgs -Value 'ACCEPT_THIRDPARTY_LICENSES=1'
Add-SilentArgument -Buffer $silentArgs -Value 'ACCEPT_REQUIRED_SOFTWARE=1'
Add-SilentArgument -Buffer $silentArgs -Value 'VM_BACKUP_WIZARD=1'
Add-SilentArgument -Buffer $silentArgs -Value 'REBOOT=ReallySuppress'
Add-SilentArgument -Buffer $silentArgs -Value '/qn /norestart'
Add-SilentArgument -Buffer $silentArgs -Value "/l*v `"$env:TEMP\$env:ChocolateyPackageName.$env:ChocolateyPackageVersion.log`""

$packageArgs = @{
  PackageName    = $env:ChocolateyPackageName
  IsoFile        = $installPath
  SoftwareName   = 'Veeam Backup Catalog*'
  File           = 'Catalog\VeeamBackupCatalog64.msi'
  FileType       = 'msi'
  SilentArgs     = $silentArgs -join ' '
  ValidExitCodes = @(0, 1638, 1641, 3010)
  Destination    = $toolsDir
}

Install-ChocolateyIsoInstallPackage @packageArgs

$patchLog = "$env:TEMP\$env:ChocolateyPackageName.$env:ChocolateyPackageVersion.patch.log"
$patchArgs = @{
  PackageName      = $packageArgs.PackageName
  IsoFile          = $installPath
  SettingsFile     = Get-ChocolateyIsoFile -IsoFile $installPath -FilePath 'Setup\VBRSettings.xml' -Destination $toolsDir -DisableLogging
  SilentArgs       = "/qn /norestart /l*v `"$patchLog`""
  ExeSilentArgs    = "/silent /noreboot /log `"$patchLog`""
  ValidExitCodes   = $packageArgs.ValidExitCodes
  Destination      = $toolsDir
  ProductName      = 'Catalog'
  DisallowMsiPatch = $true
}

Install-VeeamIsoPatchIfNeeded @patchArgs | Out-Null
