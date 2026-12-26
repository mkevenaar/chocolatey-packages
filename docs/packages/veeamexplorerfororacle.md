# Veeam Explorer for Oracle

<img
  src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@cf7a2e4f0409390349289d4e086be5a83c0cebb0/icons/veeam-explorer-for-oracle.png"
  alt="Package icon"
  width="32" height="32"/>

[![Chocolatey version][choco-docs-version]][choco-docs-package]
[![Chocolatey downloads][choco-docs-downloads]][choco-docs-package]

[choco-docs-version]: <https://img.shields.io/chocolatey/v/veeam-explorer-for-oracle.svg?label=Veeam+Explorer+for+Oracle>
[choco-docs-downloads]: <https://img.shields.io/chocolatey/dt/veeam-explorer-for-oracle.svg>
[choco-docs-package]: <https://community.chocolatey.org/packages/veeam-explorer-for-oracle>

## Usage

To install Veeam Explorer for Oracle, run the following command:

```powershell
choco install veeam-explorer-for-oracle
```

To upgrade Veeam Explorer for Oracle, run the following command:

```powershell
choco upgrade veeam-explorer-for-oracle
```

To uninstall Veeam Explorer for Oracle, run the following command:

```powershell
choco uninstall veeam-explorer-for-oracle
```

## Description

### Exit when reboot detected

When installing / upgrading these packages, I would like to advise you to enable
this feature `choco feature enable -n=exitOnRebootDetected`

### Recovery tool for Oracle

Veeam® Explorer™ for Oracle delivers low recovery time objectives (RTOs) and
recovery point objectives (RPOs) with agentless transaction log backup and
transaction-level recovery of Oracle databases — so you can restore your Oracle
database to a precise point in time, even to a specific database transaction.

Open an Oracle backup from the Windows console and select the database and
restore point. Veeam also supports recovery of Oracle RMAN plug-in backups from
supported repositories.
[Veeam database restore guide](https://helpcenter.veeam.com/docs/vbr/userguide/application_backups_restore_with_explorer.html)

**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know
[package update issues](https://github.com/mkevenaar/chocolatey-packages/issues)
that the package is no longer updating correctly.

## Links

[Chocolatey Package Page](https://community.chocolatey.org/packages/veeam-explorer-for-oracle)

[Software Site](http://www.veeam.com/)

[Package Source](https://github.com/mkevenaar/chocolatey-packages/tree/master/automatic/veeam-explorer-for-oracle)
