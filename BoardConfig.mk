# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 OpWatch-Os contributors
#
# Experimental bringup BoardConfig for OnePlus Watch 3 43 mm (OPWE242 / monaco).
# Built for AOSP 17 validation only: NOT a flashable hardware configuration.
# Exact super partition geometry, stock boot header/ramdisk parameters,
# production AVB keys, SELinux policy and kernel KMI remain pending.

include build/make/target/product/build_variables.mk

# Architecture (ARM64 primary + ARM32 secondary baseline)
include device/oneplus/OPWE242/BoardConfig.arch.fragment.mk

# Platform (observed on stock OPWE242_11_A.165: QTI monaco / SW5100)
TARGET_BOARD_PLATFORM := monaco
TARGET_BOOTLOADER_BOARD_NAME := monaco

# Observed kernel page size on stock OPWE242_11_A.165 is 4096 bytes.
TARGET_BOOTS_16K := false

# Kernel, bootloader and recovery are handled outside this bringup target
# until kernel 5.15 KMI and stock image geometry are verified.
TARGET_NO_KERNEL := true
TARGET_NO_BOOTLOADER := true
TARGET_NO_RECOVERY := true

# Filesystems (matching observed /vendor/etc/fstab.qcom on OPWE242_11_A.165)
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

# Non-A/B cache mount point observed in stock fstab.qcom
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_CACHEIMAGE_PARTITION_SIZE := 16777216

# Dynamic image sizing for bringup validation (actual stock super.img
# geometry must be extracted from full stock partition metadata before
# attempting any packaging for hardware).
BOARD_SYSTEMIMAGE_PARTITION_RESERVED_SIZE := 33554432
BOARD_SYSTEM_EXTIMAGE_PARTITION_RESERVED_SIZE := 16777216
BOARD_PRODUCTIMAGE_PARTITION_RESERVED_SIZE := 16777216
BOARD_VENDORIMAGE_PARTITION_RESERVED_SIZE := 16777216
BOARD_VENDOR_DLKMIMAGE_PARTITION_RESERVED_SIZE := 4194304
BOARD_SYSTEM_DLKMIMAGE_PARTITION_RESERVED_SIZE := 4194304

# Treble & Properties
BOARD_PROPERTY_OVERRIDES_SPLIT_ENABLED := true
USE_XML_AUDIO_POLICY_CONF := 1
TARGET_LMKD_STATS_LOG := true
BOARD_CHARGER_ENABLE_SUSPEND := true

# AVB bringup validation only (AOSP test keys, NOT valid for locked OPWE242)
BOARD_AVB_ENABLE := true
BOARD_AVB_ROLLBACK_INDEX := 0
BOARD_AVB_VBMETA_SYSTEM := system system_ext product
BOARD_AVB_VBMETA_SYSTEM_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_VBMETA_SYSTEM_ALGORITHM := SHA256_RSA2048
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := 0
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX_LOCATION := 1
