# Veeam Backup & Replication Console

<img
  src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@bf47f88e5b832965666617fda16ab0430f1f8993/icons/veeam-backup-and-replication-console.png"
  alt="Package icon"
  width="32" height="32"/>

[![Chocolatey version][choco-docs-version]][choco-docs-package]
[![Chocolatey downloads][choco-docs-downloads]][choco-docs-package]

[choco-docs-version]: <https://img.shields.io/chocolatey/v/veeam-backup-and-replication-console.svg?label=Veeam+Backup+%26+Replication+Console>
[choco-docs-downloads]: <https://img.shields.io/chocolatey/dt/veeam-backup-and-replication-console.svg>
[choco-docs-package]: <https://community.chocolatey.org/packages/veeam-backup-and-replication-console>

## Usage

To install Veeam Backup & Replication Console, run the following command:

```powershell
choco install veeam-backup-and-replication-console
```

To upgrade Veeam Backup & Replication Console, run the following command:

```powershell
choco upgrade veeam-backup-and-replication-console
```

To uninstall Veeam Backup & Replication Console, run the following command:

```powershell
choco uninstall veeam-backup-and-replication-console
```

## Description

### Exit when reboot detected

When installing / upgrading these packages, I would like to advise you to enable
this feature `choco feature enable -n=exitOnRebootDetected`

### Console for Veeam Backup & Replication

Veeam® Backup & Replication™ is a backup solution developed for VMware vSphere
and Microsoft Hyper-V virtual environments. Veeam Backup & Replication provides
a set of features for performing data protection and disaster recovery tasks.

This package installs the console MSI. Use the Management package to install the
console together with the available Explorer packages.

The Windows client connects to a backup server so operators can configure
managed infrastructure, monitor job sessions, and start recoveries. It can be
installed on a separate administration workstation.
[Veeam Console guide](https://helpcenter.veeam.com/docs/vbr/userguide/backup_console.html)

#### Package Parameters

See the
[package parameters](https://github.com/mkevenaar/chocolatey-packages/blob/master/automatic/veeam-backup-and-replication-console/PARAMETERS.md)
to set the installation directory.

- `/installDir` sets the console installation directory. Veeam documents
  `%ProgramFiles%\Veeam\Backup and Replication` as the default.
  [Veeam Help Center](https://helpcenter.veeam.com/docs/vbr/userguide/silent_mode_console.html#configuration-parameters)

Example
`choco install veeam-backup-and-replication-console --params "'/installDir:D:\Veeam'"`
**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know
[package update issues](https://github.com/mkevenaar/chocolatey-packages/issues)
that the package is no longer updating correctly.

## Links

[Chocolatey Package Page](https://community.chocolatey.org/packages/veeam-backup-and-replication-console)

[Software Site](http://www.veeam.com/)

[Package Source](https://github.com/mkevenaar/chocolatey-packages/tree/master/automatic/veeam-backup-and-replication-console)
