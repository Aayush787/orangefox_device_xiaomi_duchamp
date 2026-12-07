# SPDX-License-Identifier: Apache-2.0

# Required vendor payload checks (native recovery overlay).
# Touchscreen firmware
DUCHAMP_TOUCHSCREEN_FIRMWARE := \
    goodix_cfg_group_duchamp.bin \
    goodix_firmware_duchamp.bin \
    focaltech_ts_fw.bin

$(foreach fw,$(DUCHAMP_TOUCHSCREEN_FIRMWARE), \
    $(if $(wildcard $(DEVICE_PATH)/recovery/root/lib/firmware/$(fw)),, \
        $(error Missing touchscreen firmware $(fw). Restore the tracked payload)))
