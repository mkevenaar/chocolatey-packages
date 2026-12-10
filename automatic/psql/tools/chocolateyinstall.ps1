$ErrorActionPreference = "Stop"

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

if (!(Get-OSArchitectureWidth -Compare 64)) { throw 'psql requires 64-bit Windows.' }

$packageArgs = @{
  PackageName     = $Env:ChocolateyPackageName
  Url64           = 'https://get.enterprisedb.com/postgresql/postgresql-19.0-4-windows-x64-binaries.zip'
  Checksum64      = 'F46B3A4E94A932A3627E0EBC88935A13ED61CEE9F6C476B6860635A76EB37E80'
  ChecksumType64  = 'sha256'
  UnzipLocation   = $toolsDir
  SpecificFolder  = 'pgsql/bin'
}

Install-ChocolateyZipPackage @packageArgs

# Keep the client commands and the DLLs supplied with this release. DLL names
# change between PostgreSQL majors and EDB rebuilds.
$files = @(
  'psql.exe'
  'pg_dump.exe'
  'pg_dumpall.exe'
  'pg_restore.exe'
)

$extractedDir = [System.IO.Path]::GetFullPath((Join-Path $toolsDir 'pgsql'))
$toolsRoot = [System.IO.Path]::GetFullPath($toolsDir).TrimEnd('\') + '\'
if (!$extractedDir.StartsWith($toolsRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
  throw 'The extracted PostgreSQL directory must be inside the package tools directory.'
}
$binDir = Join-Path $extractedDir 'bin'
foreach ($file in $files) {
  if (!(Test-Path -LiteralPath (Join-Path $binDir $file) -PathType Leaf)) {
    throw "The PostgreSQL archive is missing $file"
  }
}

# Remove DLLs from the previous release before replacing the client files.
Get-ChildItem -LiteralPath $toolsDir -Filter '*.dll' -File | Remove-Item -Force
Get-ChildItem -LiteralPath $binDir -File | Where-Object {
  $_.Name -in $files -or $_.Extension -eq '.dll'
} | ForEach-Object { Move-Item -LiteralPath $_.FullName -Destination $toolsDir -Force }
Remove-Item -LiteralPath $extractedDir -Recurse -Force
