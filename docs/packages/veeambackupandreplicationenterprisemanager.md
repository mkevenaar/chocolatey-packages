# Veeam Backup Enterprise Manager

<img
  src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@911cf1949741e90d4bfcb761d75e02ec46c35a23/icons/veeam-backup-and-replication-enterprise-manager.png"
  alt="Package icon"
  width="32" height="32"/>

[![Chocolatey version][choco-docs-version]][choco-docs-package]
[![Chocolatey downloads][choco-docs-downloads]][choco-docs-package]

[choco-docs-version]: <https://img.shields.io/chocolatey/v/veeam-backup-and-replication-enterprise-manager.svg?label=Veeam+Backup+Enterprise+Manager>
[choco-docs-downloads]: <https://img.shields.io/chocolatey/dt/veeam-backup-and-replication-enterprise-manager.svg>
[choco-docs-package]: <https://community.chocolatey.org/packages/veeam-backup-and-replication-enterprise-manager>

## Usage

To install Veeam Backup Enterprise Manager, run the following command:

```powershell
choco install veeam-backup-and-replication-enterprise-manager
```

To upgrade Veeam Backup Enterprise Manager, run the following command:

```powershell
choco upgrade veeam-backup-and-replication-enterprise-manager
```

To uninstall Veeam Backup Enterprise Manager, run the following command:

```powershell
choco uninstall veeam-backup-and-replication-enterprise-manager
```

## Description

### About Veeam Backup Enterprise Manager

Veeam Backup Enterprise Manager provides a web interface for managing multiple
Veeam Backup & Replication servers and searching for backed-up data.

This package installs the Enterprise Manager MSI. Before installation, enable
the required IIS roles and services and provision a supported PostgreSQL or
Microsoft SQL Server instance. See the
[Enterprise Manager system requirements](https://helpcenter.veeam.com/docs/vbr/em/system_requirements.html).

Enterprise Manager brings jobs and reports from registered backup servers into
one view. It can also search indexed backups and delegate supported restores
without giving each operator direct access to every backup server.
[Veeam Enterprise Manager guide](https://helpcenter.veeam.com/docs/vbr/em/introduction.html)

#### Package Parameters

To have Chocolatey remember parameters on upgrade, enable
`choco feature enable -n=useRememberedArgumentsForUpgrades`.

See the
[package parameters](https://github.com/mkevenaar/chocolatey-packages/blob/master/automatic/veeam-backup-and-replication-enterprise-manager/PARAMETERS.md)
for database, service account, web, and license settings.

| Parameter | Description |
| --- | --- |
| `/installDir` | Installation directory. Veeam's documented default is `%ProgramFiles%\Veeam\Backup and Replication`. |
| `/licenseFile` | Path to an existing Enterprise Manager license file. Omit it to keep the current license. |
| `/licenseAutoUpdate` | Enable automatic license renewal and usage reporting. Defaults to on. |
| `/username`, `/password` | Supply both to run the Enterprise Manager service as a custom account. A fresh setup defaults to LocalSystem. Use a qualified account for a domain user. |
| `/sqlServer` | Existing database endpoint. Use `HOST:PORT` for PostgreSQL or `SERVER\INSTANCE` for Microsoft SQL Server. The documented PostgreSQL default is `localhost:5432`. |
| `/sqlEngine` | Select `1` for PostgreSQL or `0` for Microsoft SQL Server. Requires `/sqlServer`. |
| `/sqlDatabase` | Configuration database name. Defaults to `VeeamBackupReporting`. |
| `/sqlAuthentication` | Enable database credentials. Veeam defaults to Windows authentication. Enabling this option requires `/sqlUsername` and `/sqlPassword`. |
| `/sqlUsername`, `/sqlPassword` | Supply both login credentials. Supplying both enables database credentials unless `/sqlAuthentication` is set explicitly. |
| `/servicePort` | Enterprise Manager service TCP port. Defaults to `9394`. |
| `/httpPort` | Enterprise Manager website HTTP port. Defaults to `9080`. |
| `/httpsPort` | Enterprise Manager website HTTPS port. Defaults to `9443`. |
| `/restHttpPort` | REST API service HTTP port. Defaults to `9399`. |
| `/restHttpsPort` | REST API service HTTPS port. Defaults to `9398`. |
| `/thumbprint` | Thumbprint of the certificate for the Enterprise Manager and REST API services. Veeam generates a certificate when omitted. |
| `/checkUpdates` | Check for new Enterprise Manager versions and updates. Defaults to on. |
| `/configureSchannel` | Enable the TLS 1.2 setting for the Enterprise Manager website. Defaults to on. |

Boolean options accept a bare switch to enable them, or `1`, `0`, `true`,
`false`, `yes`, and `no`. Ports accept integers from `1` through `65535`.
Configure catalog storage and service settings with the
[Catalog package](../veeam-backup-and-replication-catalog/PARAMETERS.md).

Example
`choco install veeam-backup-and-replication-enterprise-manager --params "'/sqlEngine:1 /sqlServer:db.example.net:5432 /httpsPort:9443'"`

See the
[Veeam Help Center configuration parameters](https://helpcenter.veeam.com/docs/vbr/em/em_silent_install.html#configuration-parameters).
The ISO answer file identifies the engine codes for this media.
**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know
[package update issues](https://github.com/mkevenaar/chocolatey-packages/issues)
that the package is no longer updating correctly.

## Links

[Chocolatey Package Page](https://community.chocolatey.org/packages/veeam-backup-and-replication-enterprise-manager)

[Software Site](https://www.veeam.com/)

[Package Source](https://github.com/mkevenaar/chocolatey-packages/tree/master/automatic/veeam-backup-and-replication-enterprise-manager)
