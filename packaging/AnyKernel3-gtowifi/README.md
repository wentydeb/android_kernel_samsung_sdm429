# KernelPerfx ReSukiSU AnyKernel3 package

This is a candidate AnyKernel3 package for the Samsung Galaxy Tab A 8.0 (2019) Wi-Fi model (SM-T290, codename `gtowifi`). It contains the `Image.gz-dtb` built from the official LineageOS 22.2 kernel source with KernelSU v0.9.5 legacy support.

The installer targets the non-A/B `boot` partition reported by the official gtowifi device tree:

```text
/dev/block/bootdevice/by-name/boot
```

It uses AnyKernel3 to retain the existing Samsung/Lineage ramdisk and replace the kernel payload. It does not modify recovery, vendor, userdata, or vbmeta partitions.

## Important limitations

This package has only been build-checked in the sandbox. It has not been flashed or boot-tested on physical hardware. Make a complete recovery backup before testing, confirm the exact model is SM-T290, and keep a known-good boot image available for rollback. Do not use it on SM-T295 or another Samsung model.

The device must already satisfy the firmware and bootloader requirements documented by LineageOS. An unlocked bootloader and a recovery that can run AnyKernel3 are required. If the recovery cannot unpack this Samsung boot image format, stop and use a tested image-based flashing workflow instead.

## Build provenance

- Base source: LineageOS `android_kernel_samsung_sdm429`, branch `lineage-22.2`
- Kernel base commit: `5d3b53ae4324088f1d5f156535596f453ecc9c0a`
- Kernel release: `4.9.337-perf+`
- Defconfig: `lineageos_gtowifi_defconfig`
- KernelSU: official legacy tag `v0.9.5`
- Image: `Image.gz-dtb`
