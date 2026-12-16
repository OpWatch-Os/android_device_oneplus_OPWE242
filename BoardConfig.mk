# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 OpWatch-Os contributors
#
# Bringup BoardConfig for OnePlus Watch 3 43 mm (OPWE242 / monaco).
# Architecture switched to pure ARM32 userspace (armeabi-v7a / zygote32) to
# match the 100% ELF32 Adreno graphics/HAL stack observed on BOTH
# OnePlus Watch 3 (OPWE242, Android 14) and OnePlus Watch 4 (OPWWE261, Android 16).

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

# Observed kernel page size on both Watch 3 (5.15) and Watch 4 (6.6) is 4096 bytes.
TARGET_BOOTS_16K := false

# Kernel, bootloader and recovery handled separately
TARGET_NO_KERNEL := true
TARGET_NO_BOOTLOADER := true
TARGET_NO_RECOVERY := true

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
BOARD_CACHEIMAGE_PARTITION_SIZE := 16777216

# Dynamic image sizing for bringup validation
BOARD_SYSTEMIMAGE_PARTITION_RESERVED_SIZE := 33554432
BOARD_SYSTEM_EXTIMAGE_PARTITION_RESERVED_SIZE := 16777216
BOARD_PRODUCTIMAGE_PARTITION_RESERVED_SIZE := 16777216
BOARD_VENDORIMAGE_PARTITION_RESERVED_SIZE := 16777216
BOARD_VENDOR_DLKMIMAGE_PARTITION_RESERVED_SIZE := 4194304
BOARD_SYSTEM_DLKMIMAGE_PARTITION_RESERVED_SIZE := 4194304

# Treble, VINTF (hybrid monaco Android 16 / 202504 AIDL base) & Properties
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
