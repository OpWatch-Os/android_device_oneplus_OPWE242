# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 OpWatch-Os contributors
#
# Complete bringup BoardConfig for OnePlus Watch 3 43 mm (OPWE242 / monaco).
# - ARM32 userspace (armeabi-v7a / zygote32) matching monaco ELF32 Adreno stack
# - KMI-matched OPWE242 5.15.185 GKI kernel + vendor_ramdisk/vendor_dlkm/system_dlkm modules + dtb + dtbo
# - Exact OPWE242 boot/init_boot/vendor_boot/dtbo/super partition geometry (from stock OPWWE251/OPWE242 A.165)

include build/make/target/product/build_variables.mk

# Architecture: ARM32 userspace on ARM64 4K kernel (matches monaco/SW5100 stock)
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_VARIANT := generic
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi

# Platform (QTI monaco / SW5100 / Dialga)
TARGET_BOARD_PLATFORM := monaco
TARGET_BOOTLOADER_BOARD_NAME := monaco

# 4 KiB kernel pages (observed on OPWE242)
TARGET_BOOTS_16K := false

# Bootloader & dedicated recovery handled separately
TARGET_NO_KERNEL := false
TARGET_NO_BOOTLOADER := true
TARGET_NO_RECOVERY := true

# GKI Boot / Init Boot / Vendor Boot / DTBO (header v4, exact OPWE242 A.128 geometry)
BOARD_USES_GENERIC_KERNEL_IMAGE := true
BOARD_BOOT_HEADER_VERSION := 4
BOARD_INIT_BOOT_HEADER_VERSION := 4
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x01000000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_DTB_OFFSET := 0x01f00000

BOARD_MKBOOTIMG_ARGS := \
    --header_version $(BOARD_BOOT_HEADER_VERSION) \
    --base $(BOARD_KERNEL_BASE) \
    --pagesize $(BOARD_KERNEL_PAGESIZE) \
    --kernel_offset $(BOARD_KERNEL_OFFSET) \
    --ramdisk_offset $(BOARD_RAMDISK_OFFSET) \
    --tags_offset $(BOARD_KERNEL_TAGS_OFFSET) \
    --dtb_offset $(BOARD_DTB_OFFSET)

BOARD_MKBOOTIMG_INIT_ARGS := \
    --header_version $(BOARD_INIT_BOOT_HEADER_VERSION)

BOARD_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE := 8388608
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_DTBOIMG_PARTITION_SIZE := 10485760
BOARD_PREBUILT_DTBOIMAGE := vendor/oneplus/OPWE242/prebuilt-kernel/dtbo.img

BOARD_KERNEL_CMDLINE := \
    lpm_levels.sleep_disabled=1 \
    video=vfb:640x400,bpp=32,memsize=3072000 \
    msm_rtb.filter=0x237 \
    service_locator.enable=1 \
    swiotlb=noforce \
    kpti=off \
    cgroup.memory=nokmem,nosocket \
    loop.max_part=7

# Bringup bootconfig (stock hardware/memcg + permissive SELinux for initial ADB bringup)
BOARD_BOOTCONFIG := \
    androidboot.hardware=qcom \
    androidboot.memcg=1 \
    androidboot.selinux=permissive \
    androidboot.init_fatal_reboot_target=bootloader

# Prebuilt KMI-matched 5.15.185 kernel modules (do not strip ARM64 .ko on ARM32 target)
BOARD_DO_NOT_STRIP_VENDOR_RAMDISK_MODULES := true
BOARD_DO_NOT_STRIP_VENDOR_MODULES := true
BOARD_DO_NOT_STRIP_SYSTEM_MODULES := true

BOARD_VENDOR_RAMDISK_KERNEL_MODULES := $(sort $(wildcard vendor/oneplus/OPWE242/prebuilt-kernel/vendor_ramdisk_modules/*.ko))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat vendor/oneplus/OPWE242/prebuilt-kernel/vendor_ramdisk_modules/modules.load 2>/dev/null))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_BLOCKLIST_FILE := vendor/oneplus/OPWE242/prebuilt-kernel/vendor_ramdisk_modules/modules.blocklist

BOARD_VENDOR_KERNEL_MODULES := $(sort $(wildcard vendor/oneplus/OPWE242/prebuilt-kernel/vendor_dlkm_modules/*.ko))
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(strip $(shell cat vendor/oneplus/OPWE242/prebuilt-kernel/vendor_dlkm_modules/modules.load 2>/dev/null))
BOARD_VENDOR_KERNEL_MODULES_BLOCKLIST_FILE := vendor/oneplus/OPWE242/prebuilt-kernel/vendor_dlkm_modules/modules.blocklist

BOARD_SYSTEM_KERNEL_MODULES := $(sort $(wildcard vendor/oneplus/OPWE242/prebuilt-kernel/system_dlkm_modules/*.ko))
BOARD_SYSTEM_KERNEL_MODULES_LOAD := $(strip $(shell cat vendor/oneplus/OPWE242/prebuilt-kernel/system_dlkm_modules/modules.load 2>/dev/null))

# Filesystems (matching OPWE242 non-A/B /vendor/etc/fstab.qcom)
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_EXT4_SHARE_DUP_BLOCKS := true
BOARD_FLASH_BLOCK_SIZE := 131072

TARGET_COPY_OUT_SYSTEM_EXT := system_ext
TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
TARGET_COPY_OUT_SYSTEM_DLKM := system_dlkm

BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USES_VENDOR_DLKMIMAGE := true
BOARD_USES_SYSTEM_DLKMIMAGE := true
BOARD_USES_METADATA_PARTITION := true

# Non-A/B cache mount point observed in OPWE242 fstab.qcom
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_CACHEIMAGE_PARTITION_SIZE := 268435456
BOARD_USERDATAIMAGE_PARTITION_SIZE := 24210423296
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 71303168

# Exact OPWE242 dynamic partitions & super.img geometry (from stock dynamic_partitions_op_list)
BOARD_SUPER_PARTITION_SIZE := 5892997120
BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := system vendor product system_ext vendor_dlkm system_dlkm
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 5788139520
BOARD_BUILD_SUPER_IMAGE_BY_DEFAULT := true

BOARD_SYSTEMIMAGE_PARTITION_RESERVED_SIZE := 33554432
BOARD_SYSTEM_EXTIMAGE_PARTITION_RESERVED_SIZE := 16777216
BOARD_PRODUCTIMAGE_PARTITION_RESERVED_SIZE := 16777216
BOARD_VENDORIMAGE_PARTITION_RESERVED_SIZE := 16777216
BOARD_VENDOR_DLKMIMAGE_PARTITION_RESERVED_SIZE := 4194304
BOARD_SYSTEM_DLKMIMAGE_PARTITION_RESERVED_SIZE := 4194304

# Treble, VINTF & Properties
BOARD_PROPERTY_OVERRIDES_SPLIT_ENABLED := true
USE_XML_AUDIO_POLICY_CONF := 1
TARGET_LMKD_STATS_LOG := true
BOARD_CHARGER_ENABLE_SUSPEND := true

# AVB bringup validation (AOSP test keys)
BOARD_AVB_ENABLE := true
BOARD_AVB_ROLLBACK_INDEX := 0
BOARD_AVB_VBMETA_SYSTEM := system system_ext product
BOARD_AVB_VBMETA_SYSTEM_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_VBMETA_SYSTEM_ALGORITHM := SHA256_RSA2048
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := 0
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX_LOCATION := 1

# Allow hybrid prebuilt ELF blobs via PRODUCT_COPY_FILES during bringup
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

# VINTF device manifests (monaco Android 16 / 202504 AIDL base)
DEVICE_MANIFEST_FILE += $(wildcard vendor/oneplus/OPWE242/proprietary/vendor/etc/vintf/manifest_monaco.xml)
DEVICE_MANIFEST_FILE += $(sort $(wildcard vendor/oneplus/OPWE242/proprietary/vendor/etc/vintf/manifest/*.xml))

# Qualcomm vendor AIDs (vendor_qti_diag, vendor_rfs, etc.)
TARGET_FS_CONFIG_GEN := device/oneplus/OPWE242/config.fs

# Device framework compatibility matrix for monaco/Oplus/Wear vendor HALs
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE := device/oneplus/OPWE242/configs/framework_compatibility_matrix.xml

# Runtime hardware variant property import (43mm OPWE242 vs 46mm OPWWE251)
TARGET_VENDOR_PROP += device/oneplus/OPWE242/vendor.prop

# Vendor SELinux policy (HAL domain transitions and QTI/Oplus init domains)
BOARD_VENDOR_SEPOLICY_DIRS += device/oneplus/OPWE242/sepolicy/vendor
