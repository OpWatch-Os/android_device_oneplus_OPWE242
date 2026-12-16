# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 OpWatch-Os contributors
#
# Experimental AOSP 17 bringup lunch product for OnePlus Watch 3 43 mm (OPWE242).
# WARNING: This target validates AOSP 17 compilation with OPWE242 properties and
# Wear baseline configuration. It is NOT a complete or flashable device ROM.

# 1. Multilib runtime baseline (must be inherited before product overrides)
$(call inherit-product, device/oneplus/OPWE242/product-runtime.fragment.mk)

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

# 3. OPWE242 device configuration
$(call inherit-product, device/oneplus/OPWE242/device.mk)

# 4. Product identity
PRODUCT_NAME := opwatch_OPWE242
PRODUCT_DEVICE := OPWE242
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := OnePlus Watch 3 43mm
PRODUCT_MANUFACTURER := OnePlus

# Relax artifact path requirements during early bringup before full vendor tree
PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS := relaxed
