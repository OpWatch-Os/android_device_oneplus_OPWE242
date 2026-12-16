# OnePlus Watch 3 43 mm (`OPWE242`) — Device Tree (Experimental Android 17 Bringup)

Experimental **Android 17 (`opwatch.xml`)** bringup device tree for **OnePlus Watch 3 43 mm (`OPWE242`, hardware `XK935`, project `24968`, Qualcomm `monaco` / SW5100)**.

## Architecture & Product

- **Lunch target:** `opwatch_OPWE242-aosp_current-userdebug`
- **Userspace ABI:** pure **ARM32 (`TARGET_ARCH := arm`, `armv8-a`, `armeabi-v7a`, `zygote32`)** with **4 KiB** pages (`TARGET_BOOTS_16K := false`), matching the 100% `ELF32` Adreno graphics and QTI HAL stack observed on both OnePlus Watch 3 (`OPWE242_11_A.165`, Android 14) and OnePlus Watch 4 (`OPWWE261_11_A.115`, Android 16).
- **Wear baseline (`device.mk`, `opwatch_OPWE242.mk`):** `nosdcard,watch`, `ro.sf.lcd_density=360`, `ro.config.low_ram=true`, `ro.config.small_battery=true`, Adreno EGL/Vulkan + HDR/WCG SurfaceFlinger properties, `config.disable_cameraservice=true`, and dynamic `ext4` logical partitions + `f2fs` userdata.
- **Hybrid vendor integration:** inherits `vendor/oneplus/OPWE242/OPWE242-vendor.mk` and registers `monaco` Android 16 (`202504`) VINTF manifests via `DEVICE_MANIFEST_FILE`.

## Status & Documentation

- **Validated:** `lunch opwatch_OPWE242-aosp_current-userdebug` and full AOSP 17 Soong/Kati/SBOM/packaging graph (`m nothing`) pass cleanly.
- **Not yet flashable / boot-verified:** kernel build/KMI (`5.15` vs `6.6` forward-port), exact `super`/boot header packaging geometry, SELinux policy, production AVB keys and bootloader unlock/restoration path remain open items.
- See [docs/stock-a165-analysis.md](docs/stock-a165-analysis.md), [docs/integration-checklist.md](docs/integration-checklist.md) and `hardware.json` for full technical details.

Original device tree code and documentation are licensed under Apache-2.0.
