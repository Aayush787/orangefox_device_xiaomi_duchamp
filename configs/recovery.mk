# SPDX-License-Identifier: Apache-2.0

# Recovery debugging
TARGET_USES_LOGD := true
TWRP_INCLUDE_LOGCAT := true

# Recovery graphics
TARGET_RECOVERY_PIXEL_FORMAT := BGRA_8888
TW_THEME := portrait_hdpi
include $(DEVICE_PATH)/configs/orangefox.mk

# Display brightness
TW_BRIGHTNESS_PATH := /sys/class/leds/lcd-backlight/brightness
TW_MAX_BRIGHTNESS := 2047
TW_DEFAULT_BRIGHTNESS := 400

# USB configuration
TW_EXCLUDE_DEFAULT_USB_INIT := true

# Proprietary recovery payload
include $(DEVICE_PATH)/proprietary.mk

# Boot control
TW_EXCLUDE_LEGACY_BOOT_CONTROL := true

# Userspace fastboot
TW_INCLUDE_FASTBOOTD := true

# Recovery block-device labels
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Battery status via the native recovery sysfs reader
TW_CUSTOM_BATTERY_PATH := /sys/class/power_supply/battery

# File-based encryption
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
TW_USE_FSCRYPT_POLICY := 2

# MiTEE dependencies
TARGET_RECOVERY_DEVICE_MODULES += \
    lib_android_keymaster_keymint_utils_V3 \
    libtrusty

TW_RECOVERY_ADDITIONAL_RELINK_LIBRARY_FILES += \
    $(TARGET_OUT_SHARED_LIBRARIES)/lib_android_keymaster_keymint_utils_V3.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/libtrusty.so

# Use the recovery's native userspace
TW_EXCLUDE_APEX := true

# Recovery GUI frame rate
TW_FRAMERATE := 60

# USB OTG NTFS filesystem support
TW_INCLUDE_NTFS_3G := true

# Native userdata device-mapper cleanup before formatting.
TW_USE_DMCTL := true
