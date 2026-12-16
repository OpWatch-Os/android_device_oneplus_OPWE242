# OPWE242 stock A.165 analysis (sanitized)

Summary of non-sensitive technical facts observed from a local ADB inspection
of `OPWE242_11_A.165` (`OnePlus Watch 3 43mm`, hardware `XK935`, internal model
`Dialga`). No serial numbers, MAC addresses, credentials, host paths or
proprietary binaries are recorded here.

## 1. Platform and runtime baseline

- **Android / API level:** Android 14 (`SDK 34`, `ro.product.first_api_level=34`,
  `ro.vendor.api_level=34`, `ro.board.api_level=202404`, `ro.board.api_frozen=true`)
- **SoC / board:** Qualcomm `monaco` (SW5100), `ro.soc.manufacturer=QTI`,
  `ro.boot.hardware=qcom`, boot storage `soc/4744000.sdhci` (eMMC)
- **Co-processor MCU:** `ro.oplus.mcutype=bes`
- **Kernel:** `5.15.185-android14-11` (`arm64` kernel, 4 KiB pages,
  `CONFIG_COMPAT`, running `armv8l` userspace)
- **Userspace ABI:** `armeabi-v7a,armeabi` (`ro.product.cpu.abilist64` empty,
  `ro.zygote=zygote32`)
- **Display & memory tuning:** `ro.sf.lcd_density=360`, round small screen,
  `ro.config.low_ram=true`, `ro.config.small_battery=true`,
  `ro.opengles.version=196609` (GLES 3.1), `ro.hardware.egl=adreno`,
  `ro.hardware.vulkan=adreno`, HDR + WCG SurfaceFlinger enabled
- **NFC:** `ro.hardware.nfc_nci=nqx.default`

## 2. Partition layout and filesystems (`fstab.qcom` + `df` / `mount`)

- **Dynamic logical partitions (`ext4`, `ro.boot.dynamic_partitions=true`, non-A/B):**
  - `system` (`avb=vbmeta_system`, logical, `first_stage_mount`)
  - `system_ext` (`avb=vbmeta_system`, ~88 MiB)
  - `product` (`avb=vbmeta_system`, ~367 MiB)
  - `vendor` (`avb=vbmeta`, ~562 MiB)
  - `vendor_dlkm` (`avb=vbmeta`, ~25 MiB)
  - `system_dlkm` (`avb=vbmeta`)
- **Physical partitions:**
  - `boot`, `init_boot`, `vendor_boot`, `dtbo`, `recovery` (`emmc`, `avb=vbmeta`)
  - `cache` (`ext4`), `metadata` (`ext4`, `first_stage_mount`)
  - `userdata` (`f2fs`, ~23 GiB, FBE `aes-256-xts:aes-256-cts:v2+emmc_optimize`, `inlinecrypt`)
  - `modem` -> `/vendor/firmware_mnt` (`vfat`, ro)
  - `dsp` -> `/vendor/dsp` (`ext4`, ro)
  - `persist` -> `/mnt/vendor/persist` (`ext4`, rw)
  - `oplusreserve2` -> `/mnt/vendor/oplusreserve` (`ext4`, rw)

## 3. ELF architecture census (ADB-readable subset)

Across all 299 ELF files extracted from readable partitions:
- `/vendor/lib`: **98 / 98** are `ELF32 ARM32` (`0` ELF64)
- `/vendor/bin`: **1 / 1** readable binary is `ELF32 ARM32`
- `/system_ext/lib`: **199 / 199** are `ELF32 ARM32` (`0` ELF64)
- `/product/lib`: **1 / 1** is `ELF32 ARM32`

**Implication:** Stock graphics/HAL vendor libraries (`libEGL_adreno.so`,
`libGLESv2_adreno.so`, `eglSubDriverAndroid.so`, etc.) are strictly 32-bit
ARM. An ARM64 `SurfaceFlinger` process in Android 17 cannot load ELF32 graphics
drivers; resolving this ABI gap is a mandatory prerequisite before hardware boot.

## 4. VINTF & HAL inventory (`/vendor/etc/vintf`)

- Device manifest: `manifest_monaco.xml` (`version="8.0"`, `target-level="8"`,
  `<sepolicy><version>202404</version></sepolicy>`)
- Device compatibility matrix: `compatibility_matrix.xml` (`version="8.0"`,
  `system-sdk=34`, requires HIDL `android.hidl.allocator@1.0`,
  `android.hidl.manager@1.0`, `android.hidl.memory@1.0`,
  `android.hidl.token@1.0`, `android.frameworks.sensorservice@1.0`)
- 44 HAL fragments in `/vendor/etc/vintf/manifest/`, including:
  - Display/Graphics: `vendor.qti.hardware.display.allocator-service`,
    `composer-service-low-ram`, `displayoffload@2.0`,
    `android.hardware.graphics.mapper-impl-qti-display`
  - Sensors / Health / Wear: `android.hardware.sensors-multihal`,
    `vendor.google_clockwork.healthservices@2`, `wristorientation@1.0`,
    `aonfwloader@1.0`, `aonutility@1.0`
  - Audio / BT / Wi-Fi / NFC: `audio@7.1`, `bluetooth@1.0`, `bluetooth_audio`,
    `wifi-service`, `hostapd`, `supplicant`, `nfc-service-nxp`, `secure_element`
  - Power / Thermal / Vibrator / Security: `power`, `health-service.qti`,
    `thermal-service.qti`, `keymint-service-qti`, `vibrator`, `oplus_lmvibrator`

## 5. Remaining blockers before flashable hardware build

1. **62 / 84** paths in `vendor/oneplus/OPWE242/requirements.json` were
   extracted via non-root ADB; **22 / 84** (`/vendor/bin/*`, `/vendor/bin/hw/*`,
   `vendor_service_contexts`) plus firmware partitions (`modem`/`dsp`/`bt_firmware`)
   and exact `super`/boot header metadata require an offline full stock OTA dump.
2. **ARM64 vs ARM32 graphics/HAL ABI mismatch** on Android 17.
3. **Kernel KMI gap** (`5.15.167` A.123 published source vs `5.15.185` A.165 stock)
   plus missing external kernel build dependencies (`common/`, Clang `r487747c`,
   `kernel-build-tools`, `external/dtc`).
4. **Bootloader lock (`ro.boot.flash.locked=1`, `ro.oem_unlock_supported` unset)**
   and verified stock restoration images.
