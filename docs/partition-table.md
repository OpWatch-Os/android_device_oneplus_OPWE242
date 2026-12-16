# OnePlus Watch 3 (`monaco` / `OPWE242` & `OPWWE251`) Verified Partition Geometry

Sanitized partition geometry verified from `fastboot getvar all` (single-slot non-A/B `SWP EMMC`, `512`-byte logical/erase block size, `max-download-size=384 MiB`). No device serial numbers are included.

| Partition | Type | Hex Size | Bytes | Human Size |
|---|---|---|---|---|
| `super` | `raw` (dynamic) | `0x15F400000` | `5,892,997,120` | 5,620 MiB |
| `boot` | `raw` | `0x6000000` | `100,663,296` | 96 MiB |
| `vendor_boot` | `raw` | `0x6000000` | `100,663,296` | 96 MiB |
| `init_boot` | `raw` | `0x800000` | `8,388,608` | 8 MiB |
| `dtbo` | `raw` | `0xA00000` | `10,485,760` | 10 MiB |
| `recovery` | `raw` | `0x4400000` | `71,303,168` | 68 MiB |
| `vbmeta` | `raw` | `0x10000` | `65,536` | 64 KiB |
| `vbmeta_system` | `raw` | `0x10000` | `65,536` | 64 KiB |
| `cache` | `ext4` | `0x10000000` | `268,435,456` | 256 MiB |
| `metadata` | `raw` (`ext4`) | `0x4000000` | `67,108,864` | 64 MiB |
| `userdata` | `f2fs` | `0x5A30DBE00` | `24,210,423,296` | ~22.55 GiB |
| `modem` | `raw` (`vfat`) | `0x8200000` | `136,314,880` | 130 MiB |
| `dsp` | `raw` (`ext4`) | `0x4000000` | `67,108,864` | 64 MiB |
| `persist` | `raw` (`ext4`) | `0x2000000` | `33,554,432` | 32 MiB |
| `oplusreserve2` | `raw` (`ext4`) | `0x2000000` | `33,554,432` | 32 MiB |
