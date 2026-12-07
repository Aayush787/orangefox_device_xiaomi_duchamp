# SPDX-License-Identifier: Apache-2.0

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),duchamp)

include $(CLEAR_VARS)
LOCAL_MODULE := duchamp_recovery_event_log_tags
LOCAL_MODULE_CLASS := ETC
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_STEM := event-log-tags
LOCAL_PREBUILT_MODULE_FILE := $(TARGET_OUT)/etc/event-log-tags
LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)/system/etc
include $(BUILD_PREBUILT)

endif
