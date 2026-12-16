# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 OpWatch-Os contributors
#
# Unified AOSP 17 ARM32 Wear bringup product for OnePlus Watch 3 46 mm (OPWWE251).
# Shares the exact same monaco A.165 5.15.185 kernel, DTB, 10-entry DTBO, vendor HALs,
# and runtime variant switcher (init.opwatch.variant.rc) with OPWE242 (43 mm).

$(call inherit-product, device/oneplus/OPWE242/opwatch_OPWE242.mk)

PRODUCT_NAME := opwatch_OPWWE251
PRODUCT_DEVICE := OPWE242
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := OnePlus Watch 3 46mm
PRODUCT_MANUFACTURER := OnePlus
