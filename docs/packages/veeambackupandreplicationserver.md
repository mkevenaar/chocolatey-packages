# Veeam Backup & Replication Server

<img
  src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@6eb0335e3c55dc98da74666043bb674fa3a1a139/icons/veeam-backup-and-replication-server.png"
  alt="Package icon"
  width="32" height="32"/>

[![Chocolatey version][choco-docs-version]][choco-docs-package]
[![Chocolatey downloads][choco-docs-downloads]][choco-docs-package]

[choco-docs-version]: <https://img.shields.io/chocolatey/v/veeam-backup-and-replication-server.svg?label=Veeam+Backup+%26+Replication+Server>
[choco-docs-downloads]: <https://img.shields.io/chocolatey/dt/veeam-backup-and-replication-server.svg>
[choco-docs-package]: <https://community.chocolatey.org/packages/veeam-backup-and-replication-server>

## Usage

To install Veeam Backup & Replication Server, run the following command:

```powershell
choco install veeam-backup-and-replication-server
```

To upgrade Veeam Backup & Replication Server, run the following command:

```powershell
choco upgrade veeam-backup-and-replication-server
```

To uninstall Veeam Backup & Replication Server, run the following command:

```powershell
choco uninstall veeam-backup-and-replication-server
```

## Description

### Exit when reboot detected

When installing / upgrading these packages, I would like to advise you to enable
this feature `choco feature enable -n=exitOnRebootDetected`

### Industry-leading backup, recovery and replication software

Veeam® Backup & Replication™ helps businesses achieve comprehensive data
protection for ALL workloads — virtual, physical and cloud-based workloads. With
a single console, achieve fast, flexible and reliable backup, recovery and
replication of all applications and data.

This package installs the backup server MSI. Before installation, provision a
supported PostgreSQL or Microsoft SQL Server instance and review the
[backup server requirements](https://helpcenter.veeam.com/docs/vbr/userguide/system_requirements_backup_server.html).

The Windows backup server coordinates jobs and records configuration and session
history in its database. It manages resources such as proxies and repositories,
while operators can connect from a separate Windows console.
[Veeam backup infrastructure](https://helpcenter.veeam.com/docs/vbr/userguide/backup_architecture.html)

#### Package Parameters

To have choco remember parameters on upgrade, be sure to set
`choco feature enable -n=useRememberedArgumentsForUpgrades`.

See the
[package parameters](https://github.com/mkevenaar/chocolatey-packages/blob/master/automatic/veeam-backup-and-replication-server/PARAMETERS.md)
for database, service account, license, and port settings.

| Parameter | Description |
| --- | --- |
| `/installDir` | Installation directory. Veeam's documented default is `%ProgramFiles%\Veeam\Backup and Replication`. |
| `/licenseFile` | Path to an existing license file. Omit it to keep the current license, or use `0` for Community Edition. |
| `/licenseAutoUpdate` | Enable automatic license renewal and usage reporting. Defaults to on. |
| `/backupPort` | TCP port for the Veeam Backup Service. Defaults to `9392`. |
| `/restServicePort` | TCP port for the Veeam REST API. Defaults to `9419`. |
| `/reverseProxyPort` | TCP port for the Veeam reverse proxy. Defaults to `443`. |
| `/sqlServer` | Existing database endpoint. Use `HOST:PORT` for PostgreSQL, or `SERVER\INSTANCE` for Microsoft SQL Server. Veeam's default PostgreSQL endpoint is `localhost:5432`. With this parameter alone, the package selects Microsoft SQL Server for compatibility with existing installs. |
| `/sqlEngine` | Select `1` for PostgreSQL or `0` for Microsoft SQL Server. Requires `/sqlServer`. |
| `/sqlDatabase` | Configuration database name. Defaults to `VeeamBackup`. |
| `/sqlAuthentication` | Enable database credentials. Veeam defaults to Windows authentication. Enabling this option requires `/sqlUsername` and `/sqlPassword`. |
| `/sqlUsername`, `/sqlPassword` | Supply both login credentials. Supplying both enables database credentials unless `/sqlAuthentication` is set explicitly. |
| `/username`, `/password` | Supply both to run the Veeam Backup Service as a custom account. A fresh setup defaults to LocalSystem. Use a qualified account for a domain user. |
| `/create` | Create the local service account and add it to the local Administrators group. Requires an unqualified `/username` and `/password`. Defaults to off. |
| `/checkUpdates` | Check for new Veeam versions and updates. Defaults to on. |

Boolean options accept a bare switch to enable them, or `1`, `0`, `true`,
`false`, `yes`, and `no`. Ports accept integers from `1` through `65535`.

The legacy `/nfsDatastoreLocation` and `/mountserverPort` settings should be
configured in Veeam after installation.

Example
`choco install veeam-backup-and-replication-server --params "'/sqlEngine:1 /sqlServer:db.example.net:5432 /backupPort:9392'"`

See the
[Veeam Help Center configuration parameters](https://helpcenter.veeam.com/docs/vbr/userguide/silent_mode_vbr.html#configuration-parameters).
The ISO answer file supplies the reverse proxy port default.
**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know
[package update issues](https://github.com/mkevenaar/chocolatey-packages/issues)
that the package is no longer updating correctly.

## Links

[Chocolatey Package Page](https://community.chocolatey.org/packages/veeam-backup-and-replication-server)

[Software Site](http://www.veeam.com/)

[Package Source](https://github.com/mkevenaar/chocolatey-packages/tree/master/automatic/veeam-backup-and-replication-server)
