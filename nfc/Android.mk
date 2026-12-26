#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

# The configuration external/libnfc-nxp picks up by TARGET_HAS_NFC_CUSTOM_CONFIG.
# BUILD_COPY_HEADERS no longer serves a system library, so copy it here.
PN544_CONFIG := $(TARGET_OUT_HEADERS)/libnfc-nxp/nfc_custom_config.h
$(PN544_CONFIG): $(LOCAL_PATH)/nfc_custom_config.h
	$(copy-file-to-target)

all_copied_headers: $(PN544_CONFIG)
