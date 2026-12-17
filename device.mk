# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 OpWatch-Os contributors
#
# Device configuration for OnePlus Watch 3 43 mm (OPWE242 / monaco)
# Hybrid integration:
#   - Userspace ABI: ARM32 (armeabi-v7a / zygote32) matching monaco ELF32 Adreno stack
#   - Qualcomm monaco SoC HALs / graphics: Android 16 / 202504 AIDL (OPWWE261 base)
#   - Board-specific configs (fstab non-A/B, init, display, sensors): OPWE242 A.165

PRODUCT_SHIPPING_API_LEVEL := 34

# Dynamic partitions (ro.boot.dynamic_partitions=true)
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_USE_DYNAMIC_PARTITION_SIZE := true

# Watch form factor characteristics
PRODUCT_CHARACTERISTICS := nosdcard,watch
PRODUCT_AAPT_CONFIG := normal hdpi xhdpi
PRODUCT_AAPT_PREF_CONFIG := xhdpi

# 4 KiB kernel pages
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
    netutils-wrapper-1.0 \
    opwatch_bcb_failsafe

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

# Observed display, low-RAM and runtime properties (OPWE242_11_A.165 + monaco)
PRODUCT_PRODUCT_PROPERTIES += \
    config.disable_cameraservice=true \
    ro.config.low_ram=true \
    ro.config.small_battery=true \
    ro.config.max_starting_bg=8 \
    ro.config.per_app_memcg=false

PRODUCT_VENDOR_PROPERTIES += \
    ro.soc.manufacturer=QTI \
    ro.soc.model=monaco \
    ro.hardware.egl=adreno \
    ro.hardware.vulkan=adreno \
    ro.hardware.nfc_nci=nqx.default \
    ro.opengles.version=196609 \
    ro.surface_flinger.has_HDR_display=true \
    ro.surface_flinger.has_wide_color_display=true \
    ro.surface_flinger.use_color_management=true \
    ro.surface_flinger.max_frame_buffer_acquired_buffers=3 \
    ro.surface_flinger.set_touch_timer_ms=200 \
    ro.surface_flinger.wcg_composition_dataspace=143261696 \
    ro.surface_flinger.force_hwc_copy_for_virtual_displays=true \
    persist.vendor.usb.config=adb \
    vendor.usb.controller=4e00000.dwc3 \
    vendor.usb.use_gadget_hal=0 \
    vendor.usb.diag.func.name=ffs \
    vendor.usb.rndis.func.name=gsi \
    vendor.usb.rmnet.func.name=gsi \
    vendor.usb.rmnet.inst.name=rmnet \
    vendor.usb.dpl.inst.name=dpl \
    vendor.usb.qdss.inst.name=qdss_sw \
    ro.oem_unlock_supported=1 \
    ro.frp.pst=/dev/block/bootdevice/by-name/frp \
    ro.boot.product.vendor.sku=monaco \
    ro.bt.bdaddr_path=/mnt/vendor/persist/bdaddr.txt \
    ro.crypto.volume.filenames_mode=aes-256-cts \
    ro.crypto.allow_encrypt_override=true \
    ro.crypto.dm_default_key.options_format.version=2 \
    ro.crypto.volume.metadata.method=dm-default-key \
    ro.crypto.metadata_init_delete_all_keys.enabled=false \
    ro.hardware.keystore_desede=true \
    vendor.gatekeeper.is_security_level_spu=0 \
    ro.vendor.gfx.32bit.target=true \
    vendor.gralloc.disable_ubwc=0 \
    vendor.display.disable_scaler=0 \
    vendor.display.disable_excl_rect=0 \
    vendor.display.disable_excl_rect_partial_fb=1 \
    vendor.display.comp_mask=0 \
    vendor.display.enable_posted_start_dyn=1 \
    vendor.display.enable_optimize_refresh=1 \
    vendor.display.use_smooth_motion=1 \
    vendor.display.enable_allow_idle_fallback=1 \
    vendor.display.disable_idle_time_video=1 \
    vendor.display.disable_idle_time_hdr=1 \
    vendor.display.disable_rotator_ubwc=1 \
    vendor.display.disable_layer_stitch=1 \
    vendor.display.disable_hw_recovery_dump=1 \
    vendor.display.enable_async_powermode=1

# Hybrid vendor tree (Watch 4 monaco Android 16 SoC HALs + Watch 3 OPWE242 board configs)
$(call inherit-product-if-exists, vendor/oneplus/OPWE242/OPWE242-vendor.mk)

# Prebuilt KMI-matched Watch 3 A.165 5.15.185 kernel, DTB, and first-stage ramdisk fstab
PRODUCT_COPY_FILES += \
    vendor/oneplus/OPWE242/prebuilt-kernel/Image:kernel \
    vendor/oneplus/OPWE242/prebuilt-kernel/dtb.img:dtb.img \
    vendor/oneplus/OPWE242/proprietary/vendor/etc/fstab.qcom:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.qcom

# OPWE242 uses non-A/B dynamic partitions (BLOCK OTA, no slotselect)
AB_OTA_UPDATER := false

# Unified OnePlus Watch 3 (43 mm OPWE242 / 46 mm OPWWE251) runtime variant switcher
# and experimental bringup BCB bootonce-bootloader failsafe
PRODUCT_COPY_FILES += \
    device/oneplus/OPWE242/configs/init.opwatch.variant.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.opwatch.variant.rc \
    device/oneplus/OPWE242/configs/init.opwatch.failsafe.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.opwatch.failsafe.rc \
    device/oneplus/OPWE242/configs/opwatch_early_kmsg.sh:$(TARGET_COPY_OUT_VENDOR)/bin/opwatch_early_kmsg.sh \
    device/oneplus/OPWE242/configs/opwatch_variant_24965.prop:$(TARGET_COPY_OUT_VENDOR)/etc/opwatch_variant_24965.prop \
    device/oneplus/OPWE242/configs/opwatch_variant_24966.prop:$(TARGET_COPY_OUT_VENDOR)/etc/opwatch_variant_24966.prop \
    device/oneplus/OPWE242/configs/opwatch_variant_24967.prop:$(TARGET_COPY_OUT_VENDOR)/etc/opwatch_variant_24967.prop \
    device/oneplus/OPWE242/configs/opwatch_variant_24968.prop:$(TARGET_COPY_OUT_VENDOR)/etc/opwatch_variant_24968.prop

# Bringup-only insecure ADB (allows adb logcat/shell/reboot bootloader even if display fails)
PRODUCT_SYSTEM_PROPERTIES += \
    ro.adb.secure=0

# OpWatch-Os ROM version code and branding properties
$(call inherit-product, device/oneplus/OPWE242/opwatch_version.mk)
