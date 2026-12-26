# <img src="https://cdn.jsdelivr.net/gh/mkevenaar/chocolatey-packages@57d7fb774b68710970f5590b6fcb71568251946e/icons/veeam-backup-and-replication-catalog.png" width="48" height="48"/> [veeam-backup-and-replication-catalog](https://community.chocolatey.org/packages/veeam-backup-and-replication-catalog)

## Exit when reboot detected

When installing / upgrading these packages, I would like to advise you to enable this feature `choco feature enable -n=exitOnRebootDetected`

## Veeam Backup Catalog

Veeam Backup Catalog is a feature that stands for VM guest OS file indexing. Veeam Backup Catalog comprises Veeam Guest Catalog services that run on the following servers in the backup infrastructure: Veeam backup server and Veeam Backup Enterprise Manager server.

The Catalog stores file indexes recorded by backup jobs. With guest file indexing enabled, Enterprise Manager can search across the indexed backups for individual files and offer file-level recovery. [Veeam guest file indexing](https://helpcenter.veeam.com/docs/vbr/userguide/indexing_catalog.html)

### Package Parameters

To have choco remember parameters on upgrade, be sure to set `choco feature enable -n=useRememberedArgumentsForUpgrades`.

See the [package parameters](https://github.com/mkevenaar/chocolatey-packages/blob/master/automatic/veeam-backup-and-replication-catalog/PARAMETERS.md) for catalog storage, port, and service account settings.

<!-- PARAMETERS.md -->
**Please Note**: This is an automatically updated package. If you find it is
out of date by more than a day or two, please contact the maintainer(s) and
let them know [here](https://github.com/mkevenaar/chocolatey-packages/issues) that the package is no longer updating correctly.
