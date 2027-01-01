# FigTroniX 286 for Tang Primer 25K

**Firmware preservation • Tang Primer 25K • v1.0.0-GOLD**

FigTroniX 286 preserves a complete SPI NOR image recovered from a Tang Primer 25K. Two independent reads produced identical bytes across all 8 MiB. The archive gives future recovery work a known reference even if the original build files are unavailable.

| Evidence | Result |
| --- | --- |
| JTAG | Gowin GW5A-25 · IDCODE `0x0001281B` |
| SPI NOR | JEDEC `0B 40 17` · 8,388,608 bytes |
| Integrity | Both reads and the GOLD copy match |
| Runtime | CPU, BIOS, RAM, video, storage and boot remain unverified |

## Tang Primer 25K PMOD setup

Use the same PMOD layout as **SNESTang**. With the dock powered off, match the module orientation in the [Tang Primer 25K setup photo](https://github.com/nand2mario/snestang/blob/main/doc/images/primer25k_setup.jpg).

| Dock position | SNESTang module |
| --- | --- |
| Closest to USB-A | Tang DVI (HDMI output) |
| Middle | Controller PMOD (DS2 or SNES) |
| Opposite end | TF-Card (microSD) |

Use the [SNESTang guide](https://github.com/nand2mario/snestang/blob/main/doc/installation.md) for physical placement only. Skip its firmware programming steps. FigTroniX 286 peripheral support, including controller input, remains unverified.

## Verify in under a minute

From a Linux checkout, run the following command. It reads local files only.

```bash
./scripts/verify.sh
```

Expected output is `FigTroniX-286-GOLD.bin: OK`. The [image](firmware/FigTroniX-286-GOLD.bin) and [manifest](firmware/SHA256SUMS) travel together. The SHA-256 digest is

```text
8143ac101cbadede686f2c4380d5ab239dc7f7c47f14944338b7401c475af249
```

> **Preservation release.** GOLD identifies this capture. It does not certify a working 80286 system. The raw image includes the entire flash address range. No original `.fs`, HDL, BIOS source or reproducible build is available here.

## Field guide

- [Hardware and architecture](docs/architecture.md) separates board capabilities from observed behavior.
- [Installation, operation and recovery](docs/recovery.md) covers offline verification and the limits of hardware recovery.
- [Troubleshooting](docs/troubleshooting.md) lists stop conditions and diagnostic steps.
- [Hardware report](reports/hardware.md) and [capture report](reports/capture.md) record the evidence behind GOLD.
- [Changelog](CHANGELOG.md) tracks preservation releases.

## Handling

No license has been applied. Ownership and redistribution rights for any embedded third-party IP or ROMs remain unresolved. Public access does not grant permission to reuse or redistribute the firmware.
