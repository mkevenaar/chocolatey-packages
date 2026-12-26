# <img src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@6eb0335e3c55dc98da74666043bb674fa3a1a139/icons/veeam-backup-and-replication-server.png" width="48" height="48"/> [veeam-backup-and-replication-server](https://community.chocolatey.org/packages/veeam-backup-and-replication-server)

## Exit when reboot detected

When installing / upgrading these packages, I would like to advise you to enable this feature `choco feature enable -n=exitOnRebootDetected`

## Industry-leading backup, recovery and replication software

Veeam® Backup & Replication™ helps businesses achieve comprehensive data protection for ALL workloads — virtual, physical and cloud-based workloads. With a single console, achieve fast, flexible and reliable backup, recovery and replication of all applications and data.

This package installs the backup server MSI. Before installation, provision a supported PostgreSQL or Microsoft SQL Server instance and review the [backup server requirements](https://helpcenter.veeam.com/docs/vbr/userguide/system_requirements_backup_server.html).

The Windows backup server coordinates jobs and records configuration and session history in its database. It manages resources such as proxies and repositories, while operators can connect from a separate Windows console. [Veeam backup infrastructure](https://helpcenter.veeam.com/docs/vbr/userguide/backup_architecture.html)

### Package Parameters

To have choco remember parameters on upgrade, be sure to set `choco feature enable -n=useRememberedArgumentsForUpgrades`.

See the [package parameters](https://github.com/mkevenaar/chocolatey-packages/blob/master/automatic/veeam-backup-and-replication-server/PARAMETERS.md) for database, service account, license, and port settings.

<!-- PARAMETERS.md -->
**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know [here](https://github.com/mkevenaar/chocolatey-packages/issues) that the package is no longer updating correctly.
