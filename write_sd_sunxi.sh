#!/bin/bash
# Write U-Boot sunxi image to SD card for booting.
# Allwinner BROM loads SPL from sector 16 (8KB offset). Must write at 8KB, not 0.
#
# Usage: ./write_sd_sunxi.sh /dev/sdX
# Example: ./write_sd_sunxi.sh /dev/sdb
# Replace sdX with your SD block device (e.g. sdb on Linux). Double-check the device!

set -e
IMAGE="${IMAGE:-u-boot-sunxi-with-spl.bin}"
DEV="$1"
if [ -z "$DEV" ]; then
	echo "Usage: $0 /dev/sdX"
	echo "  Writes $IMAGE to SD at 8KB offset (sector 16) for Allwinner BROM."
	exit 1
fi
if [ ! -f "$IMAGE" ]; then
	echo "Error: $IMAGE not found. Build with: make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf-"
	exit 1
fi
echo "Writing $IMAGE to $DEV at 8KB offset (sector 16)..."
dd if="$IMAGE" of="$DEV" bs=1024 seek=8 conv=fsync
echo "Done. Set serial console to 115200 8N1 on UART0 (e.g. SUN4I: GPB22 TX, GPB23 RX)."
