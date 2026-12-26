# <img src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@911cf1949741e90d4bfcb761d75e02ec46c35a23/icons/veeam-backup-and-replication-enterprise-manager.png" width="48" height="48"/> [veeam-backup-and-replication-enterprise-manager](https://community.chocolatey.org/packages/veeam-backup-and-replication-enterprise-manager)

## Veeam Backup Enterprise Manager

Veeam Backup Enterprise Manager provides a web interface for managing multiple Veeam Backup & Replication servers and searching for backed-up data.

This package installs the Enterprise Manager MSI. Before installation, enable the required IIS roles and services and provision a supported PostgreSQL or Microsoft SQL Server instance. See the [Enterprise Manager system requirements](https://helpcenter.veeam.com/docs/vbr/em/system_requirements.html).

Enterprise Manager brings jobs and reports from registered backup servers into one view. It can also search indexed backups and delegate supported restores without giving each operator direct access to every backup server. [Veeam Enterprise Manager guide](https://helpcenter.veeam.com/docs/vbr/em/introduction.html)

### Package Parameters

To have Chocolatey remember parameters on upgrade, enable `choco feature enable -n=useRememberedArgumentsForUpgrades`.

See the [package parameters](https://github.com/mkevenaar/chocolatey-packages/blob/master/automatic/veeam-backup-and-replication-enterprise-manager/PARAMETERS.md) for database, service account, web, and license settings.

<!-- PARAMETERS.md -->
**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know [here](https://github.com/mkevenaar/chocolatey-packages/issues) that the package is no longer updating correctly.
