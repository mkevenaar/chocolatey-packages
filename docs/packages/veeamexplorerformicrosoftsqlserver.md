# Veeam Explorer for Microsoft SQL Server

<img
  src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@e6d273ee6ce90b49ee85bdac690794226200a41d/icons/veeam-explorer-for-microsoft-sql-server.png"
  alt="Package icon"
  width="32" height="32"/>

[![Chocolatey version][choco-docs-version]][choco-docs-package]
[![Chocolatey downloads][choco-docs-downloads]][choco-docs-package]

[choco-docs-version]: <https://img.shields.io/chocolatey/v/veeam-explorer-for-microsoft-sql-server.svg?label=Veeam+Explorer+for+Microsoft+SQL+Server>
[choco-docs-downloads]: <https://img.shields.io/chocolatey/dt/veeam-explorer-for-microsoft-sql-server.svg>
[choco-docs-package]: <https://community.chocolatey.org/packages/veeam-explorer-for-microsoft-sql-server>

## Usage

To install Veeam Explorer for Microsoft SQL Server, run the following command:

```powershell
choco install veeam-explorer-for-microsoft-sql-server
```

To upgrade Veeam Explorer for Microsoft SQL Server, run the following command:

```powershell
choco upgrade veeam-explorer-for-microsoft-sql-server
```

To uninstall Veeam Explorer for Microsoft SQL Server, run the following command:

```powershell
choco uninstall veeam-explorer-for-microsoft-sql-server
```

## Description

### Exit when reboot detected

When installing / upgrading these packages, I would like to advise you to enable
this feature `choco feature enable -n=exitOnRebootDetected`

### Recovery tool for Microsoft SQL Server

Veeam® Explorer™ for Microsoft SQL Server gives you fast, transaction-level
recovery of SQL databases. With agentless transaction log backup and replay1,
you can quickly perform point-in-time restores of your Microsoft SQL Server
databases — down to an individual transaction — achieving Recovery Time
Objectives (RTOs) and Recovery Point Objectives (RPOs) of < 15 minutes.

Use the Explorer in the Windows console to restore a database from a supported
backup. Point-in-time recovery uses available transaction logs, and the Explorer
offers recovery to the original or another supported SQL Server instance.
[Veeam database restore guide](https://helpcenter.veeam.com/docs/vbr/userguide/application_backups_restore_with_explorer.html)

**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know
[package update issues](https://github.com/mkevenaar/chocolatey-packages/issues)
that the package is no longer updating correctly.

## Links

[Chocolatey Package Page](https://community.chocolatey.org/packages/veeam-explorer-for-microsoft-sql-server)

[Software Site](http://www.veeam.com/)

[Package Source](https://github.com/mkevenaar/chocolatey-packages/tree/master/automatic/veeam-explorer-for-microsoft-sql-server)
