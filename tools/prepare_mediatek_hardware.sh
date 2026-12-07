#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0

set -euo pipefail

DEVICE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_ROOT="$(cd "$DEVICE_DIR/../../.." && pwd)"

REPOSITORY="https://github.com/LineageOS/android_hardware_mediatek.git"
BRANCH="lineage-23.2"
REVISION="68f9be72a32bca66e7c63d69e9739b18f13c8b48"

MTK_DIR="$SOURCE_ROOT/hardware/mediatek"

if [[ ! -e "$MTK_DIR" ]]; then
    git clone --single-branch -b "$BRANCH" \
        "$REPOSITORY" "$MTK_DIR"

    git -C "$MTK_DIR" checkout --detach "$REVISION"
fi

if [[ -n "$(git -C "$MTK_DIR" status --porcelain)" ]]; then
    echo "ERROR: MediaTek repository has local changes." >&2
    exit 1
fi

if [[ "$(git -C "$MTK_DIR" rev-parse HEAD)" != "$REVISION" ]]; then
    echo "ERROR: Unexpected MediaTek source revision." >&2
    exit 1
fi

git -C "$MTK_DIR" sparse-checkout set --no-cone \
    '/aidl/boot/' \
    '/README.md'

test -f "$MTK_DIR/aidl/boot/Android.bp"
test ! -e "$MTK_DIR/Android.bp"

echo "MediaTek boot control source prepared."
echo "Revision: $REVISION"
echo "Location: $MTK_DIR"
