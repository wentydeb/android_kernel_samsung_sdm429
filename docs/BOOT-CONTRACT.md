# gtowifi boot contract

Keep the device-specific boot contract unchanged until a new image is proven:

- Samsung SM-T290 / `gtowifi`
- Qualcomm SDM429 / `msm8937`
- ARM64
- Legacy Android boot header v1 behavior
- `Image.gz-dtb` packaging
- Recovery DTBO handling
- Official DTB extracted from the matching LineageOS boot image
- Samsung/Wingtech SignerVer02 metadata before the AVB footer where required
- AnyKernel3 settings: `BLOCK=auto`, `IS_SLOT_DEVICE=0`, `RAMDISK_COMPRESSION=auto`, `PATCH_VBMETA_FLAG=auto`

A kernel build is not a boot test. Any release must include the source commit, image hash, DTB hash, package hash and exact test status.
