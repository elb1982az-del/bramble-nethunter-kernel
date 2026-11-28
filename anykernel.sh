### AnyKernel3 — Airbomb Bramble NetHunter
## Google Pixel 4a 5G (bramble) / Pixel 5 (redfin) / Pixel 4a 5G (barbet)

properties() { '
kernel.string=Airbomb Bramble NetHunter 4.19.278 (RT5370/mac80211)
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=bramble
device.name2=redfin
device.name3=barbet
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
'; }

### AnyKernel install
BLOCK=/dev/block/by-name/boot;
IS_SLOT_DEVICE=1;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

. tools/ak3-core.sh;

dump_boot;
write_boot;
