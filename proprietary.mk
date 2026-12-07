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

# MiTEE payload
DUCHAMP_MITEE_PAYLOAD := \
    vendor/bin/tee-supplicant \
    vendor/bin/hw/android.hardware.security.keymint@3.0-service.mitee \
    vendor/bin/hw/android.hardware.gatekeeper-service.mitee \
    vendor/lib64/libteecli.so \
    vendor/lib64/libkeymint_V3.so \
    vendor/mitee/ta/4d573443-6a56-4272-ac6f2425af9ef9bb.ta \
    vendor/mitee/ta/dba51a17-0563-11e7-93b16fa7b0071a51.ta \
    system/etc/vintf/manifest/android.hardware.gatekeeper-service.mitee.xml \
    system/etc/vintf/manifest/android.hardware.security.keymint-service.mitee.xml \
    system/etc/vintf/manifest/android.hardware.security.secureclock-service.mitee.xml \
    system/etc/vintf/manifest/android.hardware.security.sharedsecret-service.mitee.xml

$(foreach blob,$(DUCHAMP_MITEE_PAYLOAD), \
    $(if $(wildcard $(DEVICE_PATH)/recovery/root/$(blob)),, \
        $(error Missing MiTEE payload $(blob). Restore the tracked payload)))
