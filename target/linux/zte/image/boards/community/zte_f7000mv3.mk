# SPDX-License-Identifier: GPL-2.0-only
# ZTE ZXHN F7000MV3 (China Mobile, HW V3.0, vid=11):
#  - ZX279133 (dual Cortex-A53), 512 MiB DDR3, 256 MiB SPI-NAND.
#  - Stock 14-partition layout identical to F7005MV3; the 5-partition ZWRT
#    layout keeps u-boot 3M @0x0, others 2M @0x300000 and parameter tags 2M
#    @0x500000 read-only and reclaims the contiguous 249 MiB region for
#    kernel 16M @0x700000 + ubi 233M @0x1700000.
#  - Ethernet: 4x 1GbE internal GE PHYs 0xa..0xd (MDIO0 -> SMAC0..3 ->
#    lan1..lan4), no external 2.5G PHY, no ZX279201 companion switch.
#  - Optical: GN28L97 XG-PON BOSA on I2C1 (gpio0.9/0.10), txp gpio2.2
#    active-low; calibration from parameter tags (bob_GN28L96_gpon.bin).
#  - USB: USB 3.0 + USB 2.0 (both xHCI enabled); no Wi-Fi.
#  - [VERIFIED 2026-12-27] Flashed to NAND on real hardware (initramfs via
#    kernel2 transition, then ubiformat + sysupgrade -n): 5 partitions,
#    UBI 1864 PEB / 0 bad, overlay ~189 MiB, lan1..lan4, PON O5 (LOID auth OK,
#    OMCI ready, calib applied), dual xHCI, 9 LEDs verified.
#    Flash write path and sysupgrade verified, so sysupgrade.bin stays enabled.

define Device/zte_f7000mv3
  $(Device/zte-xgpon-onu-nand-ubi)
  DEVICE_VENDOR := ZTE
  DEVICE_MODEL := ZXHN F7000MV3
  DEVICE_DTS := zx279133-zte-f7000mv3
  KERNEL_SIZE := 16384k
  SUPPORTED_DEVICES += zte,f7000mv3 zte,zxhn-f7000mv3
endef
TARGET_DEVICES += zte_f7000mv3
