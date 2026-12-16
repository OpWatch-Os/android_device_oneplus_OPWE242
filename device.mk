# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 OpWatch-Os contributors
#
# Experimental device configuration for OnePlus Watch 3 43 mm (OPWE242 / monaco).
# Values below reflect hardware/runtime observations from stock OPWE242_11_A.165
# combined with AOSP 17 Wear baseline packages.

# Shipping API level observed on stock OPWE242_11_A.165 (Android 14 / SDK 34)
PRODUCT_SHIPPING_API_LEVEL := 34

# Dynamic partitions (ro.boot.dynamic_partitions=true on stock)
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_USE_DYNAMIC_PARTITION_SIZE := true

# Watch form factor characteristics
PRODUCT_CHARACTERISTICS := nosdcard,watch
PRODUCT_AAPT_CONFIG := normal hdpi xhdpi
PRODUCT_AAPT_PREF_CONFIG := xhdpi

# Do not assume 16 KiB page size (stock kernel uses 4 KiB pages)
PRODUCT_NO_BIONIC_PAGE_SIZE_MACRO := true
PRODUCT_ENFORCE_RRO_TARGETS := *

# Core Wear AOSP packages (lean, no handheld/telephony bloat)
PRODUCT_PACKAGES += \
    Bluetooth \
    CertInstaller \
    DownloadProvider \
    FusedLocation \
    InputDevices \
    KeyChain \
    Launcher3QuickStep \
    Provision \
    Settings \
    StatementService \
    StorageManager \
    SystemUI \
    $(RELEASE_PACKAGE_NFC_STACK) \
    fsck.f2fs \
    init.zygote32.rc \
    netutils-wrapper-1.0

PRODUCT_HOST_PACKAGES += \
    fsck.f2fs

PRODUCT_SYSTEM_SERVER_APPS += \
    FusedLocation \
    InputDevices \
    KeyChain

PRODUCT_SYSTEM_SERVER_JARS += \
    services

# Wear public libraries list & core wearable hardware declarations
PRODUCT_COPY_FILES += \
    system/core/rootdir/etc/public.libraries.wear.txt:$(TARGET_COPY_OUT_SYSTEM)/etc/public.libraries.txt \
    frameworks/native/data/etc/wearable_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/wearable_core_hardware.xml \
    frameworks/native/data/etc/android.hardware.audio.output.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.audio.output.xml \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth_le.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.nfc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.nfc.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.accelerometer.xml \
    frameworks/native/data/etc/android.hardware.sensor.compass.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.compass.xml \
    frameworks/native/data/etc/android.hardware.sensor.gyroscope.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.gyroscope.xml \
    frameworks/native/data/etc/android.hardware.sensor.heartrate.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.heartrate.xml \
    frameworks/native/data/etc/android.hardware.sensor.stepcounter.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.stepcounter.xml \
    frameworks/native/data/etc/android.hardware.sensor.stepdetector.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.stepdetector.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.touchscreen.multitouch.xml \
    frameworks/native/data/etc/aosp_excluded_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/aosp_excluded_hardware.xml \
    $(LOCAL_PATH)/configs/wear_excluded_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/wear_excluded_hardware.xml

# Observed display, low-RAM and runtime properties (OPWE242_11_A.165)
PRODUCT_PRODUCT_PROPERTIES += \
    config.disable_cameraservice=true \
    ro.config.low_ram=true \
    ro.config.small_battery=true \
    ro.config.max_starting_bg=8 \
    ro.config.per_app_memcg=false

PRODUCT_VENDOR_PROPERTIES += \
    ro.sf.lcd_density=360 \
    ro.soc.manufacturer=QTI \
    ro.soc.model=monaco \
    ro.opengles.version=196609 \
    ro.surface_flinger.has_HDR_display=true \
    ro.surface_flinger.has_wide_color_display=true \
    ro.surface_flinger.use_color_management=true \
    ro.surface_flinger.max_frame_buffer_acquired_buffers=3 \
    ro.surface_flinger.set_touch_timer_ms=200 \
    ro.surface_flinger.wcg_composition_dataspace=143261696 \
    ro.surface_flinger.force_hwc_copy_for_virtual_displays=true

# Hook for future private/local vendor integration (not present in public tree)
$(call inherit-product-if-exists, vendor/oneplus/OPWE242/OPWE242-vendor.mk)
