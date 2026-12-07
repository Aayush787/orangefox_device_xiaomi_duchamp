# SPDX-License-Identifier: Apache-2.0

# Base Android configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# ARM64-only userspace
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)

# Generic ramdisk
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_ramdisk.mk)

# Common recovery configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Dynamic partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Virtual A/B
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)

# Recovery ramdisk overlay
TARGET_RECOVERY_DEVICE_DIRS += device/xiaomi/duchamp

# Recovery userspace ELF alignment
PRODUCT_MAX_PAGE_SIZE_SUPPORTED := 4096
PRODUCT_CHECK_PREBUILT_MAX_PAGE_SIZE := true

# MediaTek AIDL boot control HAL
PRODUCT_PACKAGES += \
    android.hardware.boot-service.mediatek_recovery

# Native Virtual A/B snapshot daemon
PRODUCT_PACKAGES += snapuserd.recovery

# MediaTek preloader mapping for recovery OTA
PRODUCT_PACKAGES += create_pl_dev.recovery

# Native recovery VINTF library
PRODUCT_PACKAGES += libvintf.recovery

# Recovery-only flashlight kernel modules
PRODUCT_COPY_FILES += \
    device/xiaomi/duchamp/prebuilt/modules/mtk_peak_power_budget.ko:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/duchamp-flashlight/modules/mtk_peak_power_budget.ko \
    device/xiaomi/duchamp/prebuilt/modules/mtk_bp_thl.ko:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/duchamp-flashlight/modules/mtk_bp_thl.ko \
    device/xiaomi/duchamp/prebuilt/modules/flashlight.ko:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/duchamp-flashlight/modules/flashlight.ko \
    device/xiaomi/duchamp/prebuilt/modules/lm3644.ko:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/duchamp-flashlight/modules/lm3644.ko

# Native recovery task profiles
PRODUCT_COPY_FILES += \
    system/core/libprocessgroup/profiles/task_profiles.json:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/task_profiles.json

# First-stage mount configuration for normal Android boot
PRODUCT_COPY_FILES += \
    device/xiaomi/duchamp/configs/fstab/fstab.mt6897:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/system/etc/fstab.mt6897

# Native event log tag definitions
PRODUCT_PACKAGES += duchamp_recovery_event_log_tags
