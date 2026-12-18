# System overview

| | |
|---|---|
| Machine | Dell OptiPlex 7050 |
| OS | Arch Linux |
| Kernel | 7.1.8-arch1-3 |
| CPU | Intel(R) Core(TM) i5-7500 CPU @ 3.40GHz |
| Threads | 4 |
| RAM | 15Gi |

## Storage

```
NAME                     SIZE TYPE FSTYPE      MOUNTPOINTS
sda                    931.5G disk             
`-sda1                 931.5G part ext4        /mnt/data
sr0                     1024M rom              
zram0                      4G disk swap        [SWAP]
nvme0n1                465.8G disk             
|-nvme0n1p1                1G part vfat        /boot
|-nvme0n1p2               46G part LVM2_member 
| `-ArchinstallVg-home 418.5G lvm  ext4        /home
`-nvme0n1p3            418.8G part LVM2_member 
  |-ArchinstallVg-root    46G lvm  ext4        /
  `-ArchinstallVg-home 418.5G lvm  ext4        /home
```

## Disk usage

```
Filesystem                      Size  Used Avail Use% Mounted on
/dev/mapper/ArchinstallVg-root   45G   28G   16G  65% /
/dev/mapper/ArchinstallVg-home  411G  224G  167G  58% /home
/dev/nvme0n1p1                 1022M  110M  913M  11% /boot
/dev/sda1                       916G  813G   57G  94% /mnt/data
```
