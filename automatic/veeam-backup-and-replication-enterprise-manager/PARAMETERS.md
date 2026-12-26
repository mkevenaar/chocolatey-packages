# Veeam Backup Enterprise Manager package parameters

Prepare IIS and the configuration database server before installation. The package passes these options to the Enterprise Manager MSI.

## Package Parameters

| Parameter | Description |
| --- | --- |
| `/installDir` | Installation directory. Veeam's documented default is `%ProgramFiles%\Veeam\Backup and Replication`. |
| `/licenseFile` | Path to an existing Enterprise Manager license file. Omit it to keep the current license. |
| `/licenseAutoUpdate` | Enable automatic license renewal and usage reporting. Defaults to on. |
| `/username`, `/password` | Supply both to run the Enterprise Manager service as a custom account. A fresh setup defaults to LocalSystem. Use a qualified account for a domain user. |
| `/sqlServer` | Existing database endpoint. Use `HOST:PORT` for PostgreSQL or `SERVER\INSTANCE` for Microsoft SQL Server. The documented PostgreSQL default is `localhost:5432`. |
| `/sqlEngine` | Select `1` for PostgreSQL or `0` for Microsoft SQL Server. Requires `/sqlServer`. |
| `/sqlDatabase` | Configuration database name. Defaults to `VeeamBackupReporting`. |
| `/sqlAuthentication` | Enable database credentials. Veeam defaults to Windows authentication. Enabling this option requires `/sqlUsername` and `/sqlPassword`. |
| `/sqlUsername`, `/sqlPassword` | Supply both login credentials. Supplying both enables database credentials unless `/sqlAuthentication` is set explicitly. |
| `/servicePort` | Enterprise Manager service TCP port. Defaults to `9394`. |
| `/httpPort` | Enterprise Manager website HTTP port. Defaults to `9080`. |
| `/httpsPort` | Enterprise Manager website HTTPS port. Defaults to `9443`. |
| `/restHttpPort` | REST API service HTTP port. Defaults to `9399`. |
| `/restHttpsPort` | REST API service HTTPS port. Defaults to `9398`. |
| `/thumbprint` | Thumbprint of the certificate for the Enterprise Manager and REST API services. Veeam generates a certificate when omitted. |
| `/checkUpdates` | Check for new Enterprise Manager versions and updates. Defaults to on. |
| `/configureSchannel` | Enable the TLS 1.2 setting for the Enterprise Manager website. Defaults to on. |

Boolean options accept a bare switch to enable them, or `1`, `0`, `true`, `false`, `yes`, and `no`. Ports accept integers from `1` through `65535`. Configure catalog storage and service settings with the [Catalog package](../veeam-backup-and-replication-catalog/PARAMETERS.md).

Example `choco install veeam-backup-and-replication-enterprise-manager --params "'/sqlEngine:1 /sqlServer:db.example.net:5432 /httpsPort:9443'"`

See the [Veeam Help Center configuration parameters](https://helpcenter.veeam.com/docs/vbr/em/em_silent_install.html#configuration-parameters). The ISO answer file identifies the engine codes for this media.
