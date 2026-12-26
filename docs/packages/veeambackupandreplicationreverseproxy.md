# Veeam Backup & Replication Reverse Proxy Service

<img
  src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@bafaa1595a39b98ae68867c7b12cf2d9e9dd2cd2/icons/veeam-backup-and-replication-reverse-proxy.png"
  alt="Package icon"
  width="32" height="32"/>

[![Chocolatey version][choco-docs-version]][choco-docs-package]
[![Chocolatey downloads][choco-docs-downloads]][choco-docs-package]

[choco-docs-version]: <https://img.shields.io/chocolatey/v/veeam-backup-and-replication-reverse-proxy.svg?label=Veeam+Backup+%26+Replication+Reverse+Proxy+Service>
[choco-docs-downloads]: <https://img.shields.io/chocolatey/dt/veeam-backup-and-replication-reverse-proxy.svg>
[choco-docs-package]: <https://community.chocolatey.org/packages/veeam-backup-and-replication-reverse-proxy>

## Usage

To install Veeam Backup & Replication Reverse Proxy Service, run the following
command:

```powershell
choco install veeam-backup-and-replication-reverse-proxy
```

To upgrade Veeam Backup & Replication Reverse Proxy Service, run the following
command:

```powershell
choco upgrade veeam-backup-and-replication-reverse-proxy
```

To uninstall Veeam Backup & Replication Reverse Proxy Service, run the following
command:

```powershell
choco uninstall veeam-backup-and-replication-reverse-proxy
```

## Description

### About Veeam Backup & Replication Reverse Proxy Service

Installs the reverse proxy service used by the Windows backup server. It handles
incoming connections for the backup server’s client interfaces, including the
desktop console and web UI. The package can set the listening port when it
differs from the media default.
[Veeam network ports](https://helpcenter.veeam.com/docs/vbr/userguide/used_ports.html)

#### Package Parameters

See the
[package parameters](https://github.com/mkevenaar/chocolatey-packages/blob/master/automatic/veeam-backup-and-replication-reverse-proxy/PARAMETERS.md).

- `/port` sets the reverse proxy TCP port. It accepts integers from `1` through
  `65535`. The ISO answer file sets the default to `443`.
  [Veeam Help Center ports](https://helpcenter.veeam.com/docs/vbr/userguide/used_ports.html)

**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know
[package update issues](https://github.com/mkevenaar/chocolatey-packages/issues)
that the package is no longer updating correctly.

## Links

[Chocolatey Package Page](https://community.chocolatey.org/packages/veeam-backup-and-replication-reverse-proxy)

[Software Site](https://www.veeam.com/)

[Package Source](https://github.com/mkevenaar/chocolatey-packages/tree/master/automatic/veeam-backup-and-replication-reverse-proxy)
