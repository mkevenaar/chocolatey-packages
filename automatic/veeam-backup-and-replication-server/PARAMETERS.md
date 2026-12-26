# Veeam Backup & Replication Server package parameters

The package passes these options to the backup server MSI. Prepare the configuration database server before installation. On an existing deployment, omit database and account parameters to let the installer use the existing configuration.

## Package Parameters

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

Boolean options accept a bare switch to enable them, or `1`, `0`, `true`, `false`, `yes`, and `no`. Ports accept integers from `1` through `65535`.

The legacy `/nfsDatastoreLocation` and `/mountserverPort` settings should be configured in Veeam after installation.

Example `choco install veeam-backup-and-replication-server --params "'/sqlEngine:1 /sqlServer:db.example.net:5432 /backupPort:9392'"`

See the [Veeam Help Center configuration parameters](https://helpcenter.veeam.com/docs/vbr/userguide/silent_mode_vbr.html#configuration-parameters). The ISO answer file supplies the reverse proxy port default.
