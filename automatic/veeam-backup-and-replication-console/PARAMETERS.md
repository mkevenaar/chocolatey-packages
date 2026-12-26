# Veeam Backup & Replication Console package parameters

## Package Parameters

The package accepts the following optional parameter.

* `/installDir` sets the console installation directory. Veeam documents `%ProgramFiles%\Veeam\Backup and Replication` as the default. [Veeam Help Center](https://helpcenter.veeam.com/docs/vbr/userguide/silent_mode_console.html#configuration-parameters)

Example `choco install veeam-backup-and-replication-console --params "'/installDir:D:\Veeam'"`
