# Experimental Linux 4.19 AnyKernel3 package

This directory defines an AnyKernel3 package for the Samsung Galaxy Tab A 8.0 (2019) Wi-Fi SM-T290 (`gtowifi`). The payload is built from the experimental `kernel-4.19` branch and concatenates `Image.gz` with `sdm429-gtowifi.dtb`.

It has only been build-checked in the sandbox. It has not been flashed or boot-tested on hardware. Keep a complete backup of the official boot image and use only on an unlocked SM-T290 with a recovery known to support this Samsung boot-image format. Do not use on SM-T295 or another model.
