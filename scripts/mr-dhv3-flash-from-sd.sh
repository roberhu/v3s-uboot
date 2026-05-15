#!/bin/sh
# Run on MR-DHV3 under Linux with SPI NAND (MTD) and SD mounted (e.g. /mnt).
# Adjust SD path and image files. Partition labels match sun8i-v3s-mr-dhv3.dts.
set -e
SD="${1:-/mnt}"
[ -d "$SD" ] || { echo "usage: $0 /path/to/sdcard_mount"; exit 1; }
command -v mtdinfo >/dev/null 2>&1 || { echo "install mtd-utils"; exit 1; }
echo "MTD layout:"; cat /proc/mtd
for img in boot0.bin uboot.bin zImage rootfs.ubi; do
  if [ -f "$SD/$img" ]; then
    echo "Found $SD/$img — write manually after verifying offset, e.g.:"
    echo "  flash_erase /dev/mtdN 0 0 && nandwrite -p /dev/mtdN $SD/$img"
  fi
done
echo "Example U-Boot SPL+U-Boot to mtd1 (uboot):"
echo "  flash_erase /dev/mtd1 0 0 && nandwrite -p /dev/mtd1 $SD/u-boot-sunxi-with-spl.bin"
