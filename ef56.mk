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

# Audio: one microphone, set over the common mixer paths
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/audio/audio.ef56.extra.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio.ef56.extra.xml

# Camera: the rear IMX135 and the calibration in its ROHM EEPROM
PRODUCT_PACKAGES += \
    libmmcamera_imx135 \
    libmmcamera_rohm_eeprom

# Camera: the IMX135 records no 4K
PRODUCT_COPY_FILES += \
    device/pantech/msm8974-common/configs/media_profiles_fhd_V1_0.xml:$(TARGET_COPY_OUT_ODM)/etc/media_profiles_V1_0.xml

# Keylayouts
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/keylayout/Atmel_maXTouch_Touchscreen.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/Atmel_maXTouch_Touchscreen.kl

# Lights
PRODUCT_PACKAGES += \
    android.hardware.lights-service.ef56

# NFC: the PN544 speaks no NCI, its HAL does for it
PRODUCT_PACKAGES += \
    nfc_nci.pn544

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/libnfc-nci.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-nci.conf \
    $(LOCAL_PATH)/rootdir/ueventd.rc:$(TARGET_COPY_OUT_ODM)/etc/ueventd.rc

# Touch: high sensitivity and the pen mode, switched on in the display
# settings
PRODUCT_PACKAGES += \
    PenMode \
    vendor.lineage.touch@1.0-service.pantech
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)/PenMode

# Touchscreen: the configuration the mXT540S keeps in its NVRAM, and those
# of the glove and pen modes
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/touch/maxtouch-mode1.cfg:$(TARGET_COPY_OUT_VENDOR)/firmware/maxtouch-mode1.cfg \
    $(LOCAL_PATH)/touch/maxtouch-mode2-text.cfg:$(TARGET_COPY_OUT_VENDOR)/firmware/maxtouch-mode2-text.cfg \
    $(LOCAL_PATH)/touch/maxtouch-mode2.cfg:$(TARGET_COPY_OUT_VENDOR)/firmware/maxtouch-mode2.cfg \
    $(LOCAL_PATH)/touch/maxtouch-mode3-text.cfg:$(TARGET_COPY_OUT_VENDOR)/firmware/maxtouch-mode3-text.cfg \
    $(LOCAL_PATH)/touch/maxtouch-mode3.cfg:$(TARGET_COPY_OUT_VENDOR)/firmware/maxtouch-mode3.cfg \
    $(LOCAL_PATH)/touch/maxtouch.cfg:$(TARGET_COPY_OUT_VENDOR)/firmware/maxtouch.cfg

# Inherit from msm8974-common
$(call inherit-product, device/pantech/msm8974-common/msm8974.mk)
