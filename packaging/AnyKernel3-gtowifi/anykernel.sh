### Experimental AnyKernel3 installer for Samsung Galaxy Tab A 8.0 (2019) Wi-Fi SM-T290
auto_properties=1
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

BLOCK=auto
IS_SLOT_DEVICE=0
RAMDISK_COMPRESSION=auto
PATCH_VBMETA_FLAG=auto
. tools/ak3-core.sh
ui_print "Experimental Linux 4.19 for gtowifi / SM-T290"
ui_print "Not boot-tested; keep a known-good boot image"
dump_boot
write_boot
