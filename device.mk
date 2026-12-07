# SPDX-License-Identifier: Apache-2.0

# Base Android configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# ARM64-only userspace
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)

# Generic ramdisk
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_ramdisk.mk)

# Common recovery configuration
$(call inherit-product, vendor/twrp/config/common.mk)
