# Lineage-Ksu integration

- Device: Samsung Galaxy Tab A 8.0 (2019), SM-T290, codename gtowifi
- Base remote: https://github.com/LineageOS/android_kernel_samsung_sdm429
- Base branch: lineage-22.2
- Base commit: 5d3b53ae4324088f1d5f156535596f453ecc9c0a
- Kernel: Linux 4.9 legacy/non-GKI
- Provider: KernelSU v0.9.5, integrated with the official setup.sh kprobe route
- Defconfig: lineageos_gtowifi_defconfig
- Added options: CONFIG_KSU=y, CONFIG_KPROBES=y, CONFIG_HAVE_KPROBES=y, CONFIG_KPROBE_EVENTS=y
- Manual hooks from gtowifi-ksu-reference were not applied because they target a separate implementation/config symbol and would be unsafe without matching KSU sources.

This repository contains source and build metadata only. No device was connected, booted, unlocked, flashed, or modified.
- KernelSU source snapshot: tag v0.9.5 from https://github.com/tiann/KernelSU
- Source is vendored under `drivers/kernelsu`; the helper checkout is intentionally not included.
