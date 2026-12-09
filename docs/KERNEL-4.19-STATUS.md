# Kernel 4.19 port status

This branch is an experimental forward-port workspace for Samsung Galaxy Tab A 8.0 (2019) Wi-Fi SM-T290 (`gtowifi`). It starts from the official LineageOS SDM429 kernel baseline and does not claim a bootable Linux 4.19 result yet.

The official 4.9 kernel, DTB, Samsung boot-image metadata, device tree, firmware and vendor modules remain the reference contract. The port must be developed in incremental commits and must keep a known-good recovery path.

## First milestones

- Record the exact 4.9 baseline and boot image metadata.
- Select and vendor a real Linux 4.19 Qualcomm base without replacing gtowifi DTS blindly.
- Port SDM429 board support and compile the full defconfig.
- Build an early-boot image with the official DTB only after the 4.19 source accepts the target configuration.
- Validate storage and display before adding BakaSU or other root modifications.

## Non-goals

- This branch does not replace the working BakaSU 4.9 branch.
- This branch does not reuse 4.9 vendor modules with a 4.19 kernel.
- This branch does not claim hardware boot until the user tests the exact image.
