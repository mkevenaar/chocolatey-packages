# CHANGELOG

## 1.2

- Added `TcpPort` and `UnqualifiedUsername` parameter validation.
- Added support for applying validation rules when a parameter dependency
  matches.
- Added EXE-specific patch arguments and an option to reject separate MSI
  patches.

## 1.1

- Added required parameter and conditional parameter dependency validation to
  `Invoke-PackageParameterValidation`
- Added `ZeroOneOrTwo` parameter validation

## 1.0

- Added `Invoke-PackageParameterValidation`
- Added `Add-SilentArgument`
- Added `Install-VeeamIsoPatchIfNeeded` to detect and apply product/global
  patches from Veeam ISO settings files.
