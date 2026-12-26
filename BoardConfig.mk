#
# Copyright (C) 2016 The CyanogenMod Project
#           (C) 2017-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
# Pantech VEGA LTE-A (EF56) on the mainline kernel: board configuration.
#

DEVICE_PATH := device/pantech/ef56

include device/pantech/msm8974-common/BoardConfigCommon.mk

# Init
TARGET_INIT_VENDOR_LIB := libinit_ef56
TARGET_RECOVERY_DEVICE_MODULES := libinit_ef56

# Kernel: the aboot reads a QCDT dt.img of the EF56S DTB alone
TARGET_CUSTOM_DTBTOOL := dtbtool_ef56
TARGET_KERNEL_CONFIG := \
    qcom_defconfig \
    pantech-msm8974.config \
    ef56.config

# NFC: the clock and the hardware setup of the PN544
TARGET_HAS_NFC_CUSTOM_CONFIG := true

# OTA
TARGET_OTA_ASSERT_DEVICE := ef56s,ef56

# Partitions
BOARD_USERDATAIMAGE_PARTITION_SIZE := 12019285504

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
