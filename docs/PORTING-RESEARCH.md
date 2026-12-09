# SM-T290 Linux 4.19 port research

## Finding

No verified public Android/Linux 4.19 kernel for Samsung SM-T290 / `gtowifi` was found in the reviewed sources. The official LineageOS kernel is Samsung/Qualcomm SDM429 at Linux 4.9.337. A generic Linux 4.19 or Qualcomm SDM660 tree is not a drop-in replacement.

A real Qualcomm 4.9-to-4.19 migration exists for Xiaomi Redmi 5 Plus / MSM8953 in `imren0x/LineageOS_vince`. Its release notes identify an initial kernel 4.19 migration and warn against dirty flashing from the 4.9 ROM. The migration required regulator, SPMI ADC/charger/flash, pinctrl, SPS, cooling, DWC3 and PMIC audio work. This proves that a Qualcomm vendor-kernel forward port is possible, but it does not prove SDM429 or Samsung compatibility.

The closest directly relevant public project is `yarons/gtowifi_lineageos` with `yarons/linux_msm89x7`. It documents an actual modern mainline boot on gtowifi and reports broad hardware support. Its kernel is newer than 4.19, so it is a hardware and device-tree reference, not a finished 4.19 source.

## Target hardware constraints

The device is Qualcomm SDM429 / msm8937, ARM64, Adreno 504, PM8953/PMI632 power hardware and WCN3660B wireless. The LineageOS device configuration uses a legacy Android boot header v1, `Image.gz-dtb`, recovery DTBO, Samsung-specific boot-image metadata and fixed kernel/ramdisk/tag offsets. The exact boot image and DTB must be preserved until a new boot path is proven.

A known Samsung/Wingtech issue requires a 512-byte SignerVer02 structure before the AVB footer for affected boot images. Losing that metadata can cause Secure Check Fail before Android starts. This is a packaging requirement, not a kernel-source fix.

## Proposed port sequence

1. Keep the known-good official 4.9/BakaSU branch as the recovery baseline.
2. Create a separate `kernel-4.19` branch and repository.
3. Freeze the official defconfig, DTS/DTBO, boot image format, cmdline, partition sizes, AVB behavior, firmware and vendor modules.
4. Select a genuine Linux 4.19 Qualcomm base, then forward-port SDM429/Samsung drivers as a coherent BSP.
5. Port build and early boot first. Add serial/ramoops diagnostics where possible.
6. Port storage, crypto/dm-verity, display/DSI/MDP/GPU, touch, USB, Wi-Fi/Bluetooth, audio, camera, sensors, charging and suspend separately.
7. Rebuild every external/vendor module. Do not reuse 4.9 modules against a 4.19 kernel.
8. Generate the exact Samsung-compatible boot image and test boot acceptance before adding KernelSU/BakaSU.
9. Add BakaSU Manual Hook only after the 4.19 kernel boots without root modifications.
10. Require repeated cold boots, display/touch, storage, USB/ADB, wireless, charging, audio, camera, suspend/resume, SELinux enforcing and recovery/Download restore before calling the port functional.

## Sources

- [1] https://github.com/LineageOS/android_kernel_samsung_sdm429 "Official Samsung SDM429 kernel"
- [2] https://github.com/LineageOS/android_device_samsung_gtowifi "Official gtowifi device tree"
- [3] https://github.com/imren0x/LineageOS_vince/releases/ "Qualcomm MSM8953 4.9-to-4.19 migration releases"
- [4] https://github.com/imren0x/kernel_devicetree_msm-4.19/commit/cd32391a3e803204c5b8baaa2eb0be7dd32a3c9e "Concrete regulator device-tree migration"
- [5] https://github.com/yarons/gtowifi_lineageos "Working modern mainline gtowifi project"
- [6] https://github.com/yarons/linux_msm89x7 "MSM89x7/SDM429 mainline kernel fork"
- [7] https://github.com/Atom-X-Devs/android_kernel_qcom_sdm660 "Qualcomm Android 4.19 comparison tree"
- [8] https://github.com/LineageOS/android_device_samsung_gtowifi/commit/2bb8adf363adc58d70b632432928434a453eeb49 "Samsung/Wingtech SignerVer02 boot-image metadata fix"
- [9] https://github.com/topjohnwu/Magisk/issues/9938 "SM-T290 Secure Check Fail evidence"
- [10] https://source.android.com/docs/core/architecture/kernel/android-common "Android Common Kernel documentation"

## Current status

This is an engineering port project, not a finished bootable kernel. The BakaSU 35252 kernel remains the known-good customization baseline. No 4.19 image should be flashed until the new source builds and the user tests it on the exact tablet.
