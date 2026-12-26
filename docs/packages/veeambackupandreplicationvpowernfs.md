# Veeam vPower NFS Service

<img
  src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@2a1b148d39075083ba9c34746c2219a56906eba9/icons/veeam-backup-and-replication-vpower-nfs.png"
  alt="Package icon"
  width="32" height="32"/>

[![Chocolatey version][choco-docs-version]][choco-docs-package]
[![Chocolatey downloads][choco-docs-downloads]][choco-docs-package]

[choco-docs-version]: <https://img.shields.io/chocolatey/v/veeam-backup-and-replication-vpower-nfs.svg?label=Veeam+vPower+NFS+Service>
[choco-docs-downloads]: <https://img.shields.io/chocolatey/dt/veeam-backup-and-replication-vpower-nfs.svg>
[choco-docs-package]: <https://community.chocolatey.org/packages/veeam-backup-and-replication-vpower-nfs>

## Usage

To install Veeam vPower NFS Service, run the following command:

```powershell
choco install veeam-backup-and-replication-vpower-nfs
```

To upgrade Veeam vPower NFS Service, run the following command:

```powershell
choco upgrade veeam-backup-and-replication-vpower-nfs
```

To uninstall Veeam vPower NFS Service, run the following command:

```powershell
choco uninstall veeam-backup-and-replication-vpower-nfs
```

## Description

### About Veeam vPower NFS Service

Installs the vPower NFS service on a Windows mount server. It exposes backup
files over NFS so supported VMware vSphere virtual machines can run directly
from their backups during Instant Recovery.
[Veeam mount servers](https://helpcenter.veeam.com/docs/vbr/userguide/mount_server.html)

#### Package Parameters

See the
[package parameters](https://github.com/mkevenaar/chocolatey-packages/blob/master/automatic/veeam-backup-and-replication-vpower-nfs/PARAMETERS.md).

- `/instantRecoveryCache` sets the directory used for instant recovery cache
  files. If omitted, Veeam chooses a disk based on available space. The
  documented default path is `C:\ProgramData\Veeam\Backup\IRCache`.
  [Veeam Help Center](https://helpcenter.veeam.com/docs/vbr/userguide/silent_mode_vbr.html#configuration-parameters)

**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know
[package update issues](https://github.com/mkevenaar/chocolatey-packages/issues)
that the package is no longer updating correctly.

## Links

[Chocolatey Package Page](https://community.chocolatey.org/packages/veeam-backup-and-replication-vpower-nfs)

[Software Site](https://www.veeam.com/)

[Package Source](https://github.com/mkevenaar/chocolatey-packages/tree/master/automatic/veeam-backup-and-replication-vpower-nfs)
