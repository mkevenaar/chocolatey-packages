# Veeam Backup & Replication Catalog package parameters

## Package Parameters

The package accepts the following optional parameters:

* `/catalogLocation` - Sets the folder where Veeam stores catalog index files. Veeam defaults to a `VBRCatalog` folder on the volume with the most free space.
* `/port` - Sets the Veeam Guest Catalog Service TCP port. Accepts integers from `1` through `65535` and defaults to `9393`.
* `/username` - Runs the Veeam Guest Catalog Service under a custom account. Use a local username or a qualified account such as `DOMAIN\username`. A fresh installation defaults to LocalSystem.
* `/password` - Supplies the service account password. Use this together with `/username`.
* `/create` - Creates a local account and adds it to the local Administrators group. Requires an unqualified `/username` and `/password`.

`/create` defaults to off. Use the switch by itself or set it to `1`, `true`, or `yes` to enable it. Use `0`, `false`, or `no` to disable it.

Example: `choco install veeam-backup-and-replication-catalog --params "/port:9000 /catalogLocation:D:\VBRCatalog"`

See the [Veeam Help Center catalog settings](https://helpcenter.veeam.com/docs/vbr/em/em_silent_install.html#configuration-parameters) for the Veeam catalog port and storage defaults. The Catalog MSI's service account properties are defined in the ISO setup settings.
