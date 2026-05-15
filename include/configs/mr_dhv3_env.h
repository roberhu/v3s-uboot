/* SPDX-License-Identifier: GPL-2.0+ */
/*
 * MR-DHV3 (SPI NAND W25N01G): U-Boot in this tree has no SPI-NAND driver.
 * Use these env vars to boot a Linux image from SD, then flash MTD from Linux
 * (e.g. dd/flash_erase+nandwrite to /dev/mtdN). Partition names match
 * arch/arm/dts sun8i-v3s-mr-dhv3.dts (Linux).
 */
#ifndef __CONFIG_MR_DHV3_ENV_H
#define __CONFIG_MR_DHV3_ENV_H

#ifdef CONFIG_MR_DHV3
#define MR_DHV3_ENV_APPEND \
	"spi_nand_info=MR-DHV3 W25N01G: flash from SD under Linux; see /proc/mtd\0" \
	"bootsd_zimage=fatload mmc 0:1 ${kernel_addr_r} zImage && " \
		"fatload mmc 0:1 ${fdt_addr_r} ${fdtfile} && " \
		"bootz ${kernel_addr_r} - ${fdt_addr_r}\0" \
	"bootsd_ext4=ext4load mmc 0:1 ${kernel_addr_r} /boot/zImage && " \
		"ext4load mmc 0:1 ${fdt_addr_r} /boot/${fdtfile} && " \
		"bootz ${kernel_addr_r} - ${fdt_addr_r}\0"
#else
#define MR_DHV3_ENV_APPEND
#endif

#endif /* __CONFIG_MR_DHV3_ENV_H */
