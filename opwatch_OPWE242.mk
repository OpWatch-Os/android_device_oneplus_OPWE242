# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 OpWatch-Os contributors
#
# Experimental AOSP 17 ARM32 Wear bringup product for OnePlus Watch 3 43 mm (OPWE242)
# using hybrid Qualcomm monaco Android 16 (OPWWE261) SoC HALs + OPWE242 board configs.

# 1. Pure ARM32 userspace runtime (matches ELF32 Adreno graphics on monaco)
TARGET_SUPPORTS_32_BIT_APPS := true
TARGET_SUPPORTS_64_BIT_APPS := false
PRODUCT_VENDOR_PROPERTIES += ro.zygote=zygote32

# 2. Core AOSP system / system_ext / product / vendor baselines
$(call inherit-product, $(SRC_TARGET_DIR)/product/base_system.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_default.mk)
$(call inherit-product-if-exists, external/hyphenation-patterns/patterns.mk)
$(call inherit-product-if-exists, external/noto-fonts/fonts.mk)
$(call inherit-product-if-exists, external/roboto-fonts/fonts.mk)
$(call inherit-product-if-exists, frameworks/base/data/keyboards/keyboards.mk)
$(call inherit-product-if-exists, frameworks/base/data/fonts/fonts.mk)

$(call inherit-product, $(SRC_TARGET_DIR)/product/base_system_ext.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base_product.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/handheld_vendor.mk)

# 3. OPWE242 device configuration (+ hybrid vendor hook)
$(call inherit-product, device/oneplus/OPWE242/device.mk)

# 4. Product identity
PRODUCT_NAME := opwatch_OPWE242
PRODUCT_DEVICE := OPWE242
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := OnePlus Watch 3 43mm
PRODUCT_MANUFACTURER := OnePlus

PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS := relaxed
