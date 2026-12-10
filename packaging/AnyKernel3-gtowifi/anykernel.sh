### AnyKernel3 installer for Samsung Galaxy Tab A 8.0 (2019) SM-T290
## gtowifi / LineageOS 22.2 kernel 4.19 experimental support

properties() { '
kernel.string=Experimental Linux 4.19 for gtowifi
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=gtowifi
device.name2=SM-T290
supported.versions=15
'; }

# Let AnyKernel3 resolve the boot block from the recovery environment. Some
# gtowifi recoveries expose the Samsung by-name path differently.
BLOCK=auto;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
# Preserve the recovery's existing AVB handling for this device.
PATCH_VBMETA_FLAG=auto;

. tools/ak3-core.sh;

ui_print ""
ui_print "Experimental Linux 4.19: gtowifi / SM-T290"
ui_print "Not boot-tested; keep a known-good boot image"
ui_print ""

# Preserve the Samsung/Lineage ramdisk and replace only the kernel payload.
dump_boot;
write_boot;
