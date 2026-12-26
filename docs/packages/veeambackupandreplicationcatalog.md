# Veeam Backup & Replication Catalog

<img
  src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@57d7fb774b68710970f5590b6fcb71568251946e/icons/veeam-backup-and-replication-catalog.png"
  alt="Package icon"
  width="32" height="32"/>

[![Chocolatey version][choco-docs-version]][choco-docs-package]
[![Chocolatey downloads][choco-docs-downloads]][choco-docs-package]

[choco-docs-version]: <https://img.shields.io/chocolatey/v/veeam-backup-and-replication-catalog.svg?label=Veeam+Backup+%26+Replication+Catalog>
[choco-docs-downloads]: <https://img.shields.io/chocolatey/dt/veeam-backup-and-replication-catalog.svg>
[choco-docs-package]: <https://community.chocolatey.org/packages/veeam-backup-and-replication-catalog>

## Usage

To install Veeam Backup & Replication Catalog, run the following command:

```powershell
choco install veeam-backup-and-replication-catalog
```

To upgrade Veeam Backup & Replication Catalog, run the following command:

```powershell
choco upgrade veeam-backup-and-replication-catalog
```

To uninstall Veeam Backup & Replication Catalog, run the following command:

```powershell
choco uninstall veeam-backup-and-replication-catalog
```

## Description

### Exit when reboot detected

When installing / upgrading these packages, I would like to advise you to enable
this feature `choco feature enable -n=exitOnRebootDetected`

### Veeam Backup Catalog

Veeam Backup Catalog is a feature that stands for VM guest OS file indexing.
Veeam Backup Catalog comprises Veeam Guest Catalog services that run on the
following servers in the backup infrastructure: Veeam backup server and Veeam
Backup Enterprise Manager server.

The Catalog stores file indexes recorded by backup jobs. With guest file
indexing enabled, Enterprise Manager can search across the indexed backups for
individual files and offer file-level recovery.
[Veeam guest file indexing](https://helpcenter.veeam.com/docs/vbr/userguide/indexing_catalog.html)

#### Package Parameters

To have choco remember parameters on upgrade, be sure to set
`choco feature enable -n=useRememberedArgumentsForUpgrades`.

See the
[package parameters](https://github.com/mkevenaar/chocolatey-packages/blob/master/automatic/veeam-backup-and-replication-catalog/PARAMETERS.md)
for catalog storage, port, and service account settings.

- `/catalogLocation` - Sets the folder where Veeam stores catalog index files.
  Veeam defaults to a `VBRCatalog` folder on the volume with the most free
  space.
- `/port` - Sets the Veeam Guest Catalog Service TCP port. Accepts integers from
  `1` through `65535` and defaults to `9393`.
- `/username` - Runs the Veeam Guest Catalog Service under a custom account. Use
  a local username or a qualified account such as `DOMAIN\username`. A fresh
  installation defaults to LocalSystem.
- `/password` - Supplies the service account password. Use this together with
  `/username`.
- `/create` - Creates a local account and adds it to the local Administrators
  group. Requires an unqualified `/username` and `/password`.

`/create` defaults to off. Use the switch by itself or set it to `1`, `true`, or
`yes` to enable it. Use `0`, `false`, or `no` to disable it.

Example:
`choco install veeam-backup-and-replication-catalog --params "/port:9000 /catalogLocation:D:\VBRCatalog"`

See the
[Veeam Help Center catalog settings](https://helpcenter.veeam.com/docs/vbr/em/em_silent_install.html#configuration-parameters)
for the Veeam catalog port and storage defaults. The Catalog MSI's service
account properties are defined in the ISO setup settings.
**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know
[package update issues](https://github.com/mkevenaar/chocolatey-packages/issues)
that the package is no longer updating correctly.

## Links

[Chocolatey Package Page](https://community.chocolatey.org/packages/veeam-backup-and-replication-catalog)

[Software Site](https://www.veeam.com)

[Package Source](https://github.com/mkevenaar/chocolatey-packages/tree/master/automatic/veeam-backup-and-replication-catalog)
