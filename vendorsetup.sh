#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0

if [[ "${FOX_BUILD_DEVICE:-}" == "duchamp" ]]; then
    # A/B
    export FOX_AB_DEVICE=1
    export FOX_VIRTUAL_AB_DEVICE=1

    # Vendor boot recovery
    export FOX_VENDOR_BOOT_RECOVERY=1
    export FOX_INSTALLER_VENDOR_BOOT_RAMDISK_INSTALL=1

    # Native battery reporting
    export OF_USE_LEGACY_BATTERY_SERVICES=1

    # Recovery utilities
    export FOX_USE_LZ4_BINARY=1
fi
