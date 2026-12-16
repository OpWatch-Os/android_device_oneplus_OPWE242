# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 OpWatch-Os contributors
#
# Unified Android 17 ARM32 Wear bringup products for OnePlus Watch 3:
#   - opwatch_OPWE242  (43 mm, default + runtime auto-switch for both 43 mm & 46 mm)
#   - opwatch_OPWWE251 (46 mm, runtime auto-switch for both 43 mm & 46 mm)

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/opwatch_OPWE242.mk \
    $(LOCAL_DIR)/opwatch_OPWWE251.mk
