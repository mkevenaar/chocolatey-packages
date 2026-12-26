# Veeam vPower NFS Service package parameters

## Package Parameters

The parameter is optional.

* `/instantRecoveryCache` sets the directory used for instant recovery cache files. If omitted, Veeam chooses a disk based on available space. The documented default path is `C:\ProgramData\Veeam\Backup\IRCache`. [Veeam Help Center](https://helpcenter.veeam.com/docs/vbr/userguide/silent_mode_vbr.html#configuration-parameters)
