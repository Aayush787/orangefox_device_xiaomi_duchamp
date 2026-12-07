# SPDX-License-Identifier: Apache-2.0

# Recovery graphics
TARGET_RECOVERY_PIXEL_FORMAT := BGRA_8888
TW_THEME := portrait_hdpi

# Display brightness
TW_BRIGHTNESS_PATH := /sys/class/leds/lcd-backlight/brightness
TW_MAX_BRIGHTNESS := 2047
TW_DEFAULT_BRIGHTNESS := 400

# Proprietary recovery payload
include $(DEVICE_PATH)/proprietary.mk

# Userspace fastboot
TW_INCLUDE_FASTBOOTD := true

# Battery status via the native recovery sysfs reader
TW_CUSTOM_BATTERY_PATH := /sys/class/power_supply/battery
