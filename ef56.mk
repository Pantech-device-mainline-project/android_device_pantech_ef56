#
# Copyright (C) 2016 The CyanogenMod Project
#           (C) 2017-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/pantech/ef56

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay

# Vendor security patch level
PRODUCT_PROPERTY_OVERRIDES += \
    ro.lineage.build.vendor_security_patch=2016-09-01

# Camera: the rear IMX135 and the calibration in its ROHM EEPROM
PRODUCT_PACKAGES += \
    libmmcamera_imx135 \
    libmmcamera_rohm_eeprom

# Keylayouts
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/keylayout/Atmel_maXTouch_Touchscreen.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/Atmel_maXTouch_Touchscreen.kl

# Lights
PRODUCT_PACKAGES += \
    android.hardware.lights-service.ef56

# NFC: the PN544, driven by the NFC app itself through libnfc-nxp in place of
# the NCI stack of the PN547. Its firmware is left alone.
PRODUCT_PACKAGES += \
    Nfc \
    nfc.msm8974

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/permissions/android.hardware.nfc.nohce.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.nohce.xml \
    $(LOCAL_PATH)/rootdir/ueventd.rc:$(TARGET_COPY_OUT_ODM)/etc/ueventd.rc

# Inherit from msm8974-common
$(call inherit-product, device/pantech/msm8974-common/msm8974.mk)
