# Veeam Backup & Replication Management Console

<img
  src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@d10e954a072b3acd4a9e76cde07014dc373eb969/icons/veeam-backup-and-replication-management.png"
  alt="Package icon"
  width="32" height="32"/>

[![Chocolatey version][choco-docs-version]][choco-docs-package]
[![Chocolatey downloads][choco-docs-downloads]][choco-docs-package]

[choco-docs-version]: <https://img.shields.io/chocolatey/v/veeam-backup-and-replication-management.svg?label=Veeam+Backup+%26+Replication+Management+Console>
[choco-docs-downloads]: <https://img.shields.io/chocolatey/dt/veeam-backup-and-replication-management.svg>
[choco-docs-package]: <https://community.chocolatey.org/packages/veeam-backup-and-replication-management>

## Usage

To install Veeam Backup & Replication Management Console, run the following
command:

```powershell
choco install veeam-backup-and-replication-management
```

To upgrade Veeam Backup & Replication Management Console, run the following
command:

```powershell
choco upgrade veeam-backup-and-replication-management
```

To uninstall Veeam Backup & Replication Management Console, run the following
command:

```powershell
choco uninstall veeam-backup-and-replication-management
```

## Description

### Exit when reboot detected

When installing / upgrading these packages, I would like to advise you to enable
this feature `choco feature enable -n=exitOnRebootDetected`

### Console for Veeam Backup & Replication

Veeam® Backup & Replication™ is a backup solution developed for VMware vSphere
and Microsoft Hyper-V virtual environments. Veeam Backup & Replication provides
a set of features for performing data protection and disaster recovery tasks.

Use this metapackage on a Windows administration workstation to connect to a
backup server and recover application items. Chocolatey installs the console,
its supporting services, and the Explorers from the same Veeam release. The
console package also pulls in the required .NET runtimes, PowerShell, and
WebView2.
[Veeam console requirements](https://helpcenter.veeam.com/docs/vbr/userguide/system_requirements_console.html)

#### Console components

- [Veeam Backup & Replication Console](https://community.chocolatey.org/packages/veeam-backup-and-replication-console)
- [Veeam OpenSSL FIPS Redistributable](https://community.chocolatey.org/packages/veeam-backup-and-replication-openssl-fips)
- [Veeam Installer Service](https://community.chocolatey.org/packages/veeam-backup-and-replication-installer-service)
- [Veeam Mount Service](https://community.chocolatey.org/packages/veeam-backup-and-replication-mount-service)
- [Veeam Backup Transport Service](https://community.chocolatey.org/packages/veeam-backup-and-replication-transport-service)
- [VMware VDDK for Veeam Backup & Replication](https://community.chocolatey.org/packages/veeam-backup-and-replication-vmware-vddk)
- [Veeam Explorers Recovery Service](https://community.chocolatey.org/packages/veeam-backup-and-replication-standby-service)

#### Explorers

- [Veeam Explorer for Microsoft Active Directory](https://community.chocolatey.org/packages/veeam-explorer-for-microsoft-active-directory)
- [Veeam Explorer for Microsoft Exchange](https://community.chocolatey.org/packages/veeam-explorer-for-microsoft-exchange)
- [Veeam Explorer for Microsoft SharePoint](https://community.chocolatey.org/packages/veeam-explorer-for-microsoft-sharepoint)
- [Veeam Explorer for Microsoft SQL Server](https://community.chocolatey.org/packages/veeam-explorer-for-microsoft-sql-server)
- [Veeam Explorer for MongoDB](https://community.chocolatey.org/packages/veeam-explorer-for-mongodb)
- [Veeam Explorer for Oracle](https://community.chocolatey.org/packages/veeam-explorer-for-oracle)
- [Veeam Explorer for PostgreSQL](https://community.chocolatey.org/packages/veeam-explorer-for-postgresql)
- [Veeam Explorer for SAP HANA](https://community.chocolatey.org/packages/veeam-explorer-for-sap-hana)

**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know
[package update issues](https://github.com/mkevenaar/chocolatey-packages/issues)
that the package is no longer updating correctly.

## Links

[Chocolatey Package Page](https://community.chocolatey.org/packages/veeam-backup-and-replication-management)

[Software Site](http://www.veeam.com/)

[Package Source](https://github.com/mkevenaar/chocolatey-packages/tree/master/automatic/veeam-backup-and-replication-management)
