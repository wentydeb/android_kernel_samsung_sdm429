# ReSukiSU Legacy Integration Status

This branch contains an experimental ReSukiSU integration for the Samsung Galaxy Tab A 8.0 (2019) Wi-Fi (`gtowifi`) kernel.

## Baseline

- Kernel source: official LineageOS `lineage-22.2` Samsung SDM429 tree
- Kernel base: Linux `4.9.337-perf+`
- Provider: ReSukiSU revision `54e7551e01bb131403aa8e600147fee40b2ee000`
- Hook mode: non-GKI `CONFIG_KSU_MANUAL_HOOK=y`
- Auto hooks enabled: setuid, init.rc/read and input-handler
- SUSFS: intentionally disabled in the baseline build
- Baseline image: `out-susfs/arch/arm64/boot/Image.gz-dtb`
- Baseline image SHA-256: `51683c1be0e64646e6cdd883f96bfe36093a021e1043e20e87027a71fe504f50`

The baseline build passed ReSukiSU's manual-hook checker for execveat, faccessat, stat, newfstat, fstat64 and reboot. The required call sites are maintained as small, guarded changes in the gtowifi Linux 4.9 source; no device-specific code or device tree was copied from another project.

## Integration decisions

ReSukiSU is vendored under `drivers/kernelsu` rather than linked to an external checkout. The Kbuild metadata is pinned to the provider revision so a clean checkout does not require a Git submodule. The provider UAPI headers are included from the matching ReSukiSU revision.

The Xiaomi SDM845 project `GuLingguang/xiaomi-sdm845-kernel-pro` was used as a reference for the manual-hook and SUSFS-on-4.9 approach only. Its device tree, board configuration, drivers and packaging are not reused here.

## SUSFS plan

The SUSFS `kernel-4.9` patch is being applied after the plain ReSukiSU baseline. Context differences in Samsung's 4.9.337 tree are resolved file by file. The SUSFS kernel-4.9 patch was evaluated after the baseline build. Most VFS hunks apply, but the provider revision used here does not include the matching SUSFS core (`susfs_def.h` and its implementation), while the available `10_enable_susfs_for_ksu.patch` targets the older KernelSU source layout. The partial attempt is intentionally not committed. SUSFS therefore remains disabled in this branch rather than being published as a broken integration.

This branch is experimental and has not been boot-tested or flashed on physical hardware.
