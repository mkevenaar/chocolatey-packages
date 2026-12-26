# Veeam Backup & Replication ISO downloader

<img
  src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@6ecae770484ca56a47b75f208af3d42b68b23760/icons/veeam-backup-and-replication-iso.png"
  alt="Package icon"
  width="32" height="32"/>

[![Chocolatey version][choco-docs-version]][choco-docs-package]
[![Chocolatey downloads][choco-docs-downloads]][choco-docs-package]

[choco-docs-version]: <https://img.shields.io/chocolatey/v/veeam-backup-and-replication-iso.svg?label=Veeam+Backup+%26+Replication+ISO+downloader>
[choco-docs-downloads]: <https://img.shields.io/chocolatey/dt/veeam-backup-and-replication-iso.svg>
[choco-docs-package]: <https://community.chocolatey.org/packages/veeam-backup-and-replication-iso>

## Usage

To install Veeam Backup & Replication ISO downloader, run the following command:

```powershell
choco install veeam-backup-and-replication-iso
```

To upgrade Veeam Backup & Replication ISO downloader, run the following command:

```powershell
choco upgrade veeam-backup-and-replication-iso
```

To uninstall Veeam Backup & Replication ISO downloader, run the following
command:

```powershell
choco uninstall veeam-backup-and-replication-iso
```

## Description

### Exit when reboot detected

When installing / upgrading these packages, I would like to advise you to enable
this feature `choco feature enable -n=exitOnRebootDetected`

### Veeam Backup & Replication

Veeam® Backup & Replication™ is a backup solution developed for VMware vSphere
and Microsoft Hyper-V virtual environments. Veeam Backup & Replication provides
a set of features for performing data protection and disaster recovery tasks.

This helper package downloads the Veeam Backup & Replication Windows
installation ISO. To install Veeam components, use their Chocolatey packages.

The package verifies the download against the SHA-256 checksum published by
Veeam. Component packages reuse this local image and mount it when their
installer needs a file.
[Veeam release and media information](https://www.veeam.com/kb4738)

- [Veeam Backup & Replication Server](https://community.chocolatey.org/packages/veeam-backup-and-replication-server)
- [Veeam Backup & Replication Console](https://community.chocolatey.org/packages/veeam-backup-and-replication-console)
- [Veeam Backup Catalog](https://community.chocolatey.org/packages/veeam-backup-and-replication-catalog)
- [Veeam Backup Enterprise Manager](https://community.chocolatey.org/packages/veeam-backup-and-replication-enterprise-manager)
- [Veeam Explorer for Microsoft Active Directory](https://community.chocolatey.org/packages/veeam-explorer-for-microsoft-active-directory)
- [Veeam Explorer for Microsoft Exchange](https://community.chocolatey.org/packages/veeam-explorer-for-microsoft-exchange)
- [Veeam Explorer for Microsoft SharePoint](https://community.chocolatey.org/packages/veeam-explorer-for-microsoft-sharepoint)
- [Veeam Explorer for Microsoft SQL Server](https://community.chocolatey.org/packages/veeam-explorer-for-microsoft-sql-server)
- [Veeam Explorer for Oracle](https://community.chocolatey.org/packages/veeam-explorer-for-oracle)
- [Veeam Backup & Replication Management](https://community.chocolatey.org/packages/veeam-backup-and-replication-management)

**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know
[package update issues](https://github.com/mkevenaar/chocolatey-packages/issues)
that the package is no longer updating correctly.

## Links

[Chocolatey Package Page](https://community.chocolatey.org/packages/veeam-backup-and-replication-iso)

[Software Site](https://www.veeam.com)

[Package Source](https://github.com/mkevenaar/chocolatey-packages/tree/master/automatic/veeam-backup-and-replication-iso)
