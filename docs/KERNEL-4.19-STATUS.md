# Kernel 4.19 port status

This branch is an experimental LineageOS 22.2 integration workspace for Samsung Galaxy Tab A 8.0 (2019) Wi-Fi SM-T290 (`gtowifi`). It starts from the Qualcomm Linux 4.19.297 Android kernel base and the official LineageOS SDM429/SM-T290 boot contract. It does not claim a bootable or functional Linux 4.19 result until the user tests an image on the tablet.

## Completed milestones

- The branch was switched to the Qualcomm Linux 4.19.297 base.
- SDM429/MSM8937 device-tree dependencies, PMI632 regulators, panels and headers were imported from the official LineageOS reference.
- The generic `sdm429.dtb` and the first full `Image.gz` build compile successfully.
- `CONFIG_IPA` and residual RMNET/IPA options are disabled for the Wi-Fi-only SM-T290; UFS options are also disabled because the official boot contract exposes eMMC through `7824900.sdhci`.
- The vendor RTIC annotation on `selinux_state` was removed because the 4.19 linker has no matching RTIC section.
- A board-labelled `sdm429-gtowifi.dtb` target now builds from the imported SDM429 MTP hardware description. The official DTBO still remains the reference for board-specific camera, touch, panel and key overlays.

## Current build checkpoint

The successful generic build produced `Image`, `Image.gz`, six modules and DTBs. The integration branch uses the device-named `lineageos_gtowifi_4.19_defconfig` derived from the Qualcomm SDM429 configuration; they are development outputs, not a tested tablet kernel.

The remaining build diagnostics are three section-mismatch warnings for exported regulator init symbols: `rpm_smd_regulator_driver_init`, `cpr_regulator_init` and `spm_regulator_init`. They do not prevent the image from linking and will be reviewed separately.

## Official gtowifi boot contract

The reference LineageOS boot image uses Android boot header v1, a gzip kernel, a Qualcomm SDM429 MTP DTB, Samsung `SIGNER_VER02` metadata, AVB metadata and a separate DTBO image. Its boot command line identifies `androidboot.bootdevice=7824900.sdhci`; no 4.19 image is considered bootable until this layout and the physical device response are validated.

## Next work

- Compare the compiled `sdm429-gtowifi.dtb` against the official DTB/DTBO and port only compatible board nodes into 4.19.
- Reduce the inherited Qualcomm defconfig further while preserving eMMC, MDSS/DSI, USB, WCNSS, touch, audio, PMIC and thermal paths.
- Build an `Image.gz-dtb` and an explicitly experimental AnyKernel3 package only after the target DTB and image layout are coherent.
- Keep BakaSU and ReSukiSU 4.9 branches separate until the clean 4.19 boot path exists.
- This branch targets the LineageOS 22.2 Android 15 userspace, but kernel/userspace compatibility is pending physical boot validation.

## Non-goals

- This branch does not replace the working BakaSU 4.9 branch.
- This branch does not reuse 4.9 vendor modules with a 4.19 kernel.
- This branch does not claim hardware boot or functionality before the user tests the exact image.
