# FigTroniX 286 for Tang Primer 25K

**Firmware preservation • Tang Primer 25K • v1.0.0-GOLD**

FigTroniX 286 preserves a complete SPI NOR image recovered from a Tang Primer 25K. Two independent reads produced identical bytes across all 8 MiB. The archive gives future recovery work a known reference even if the original build files are unavailable.

| Evidence | Result |
| --- | --- |
| JTAG | Gowin GW5A-25 · IDCODE `0x0001281B` |
| SPI NOR | JEDEC `0B 40 17` · 8,388,608 bytes |
| Integrity | Both reads and the GOLD copy match |
| Runtime | Owner reports a working DOS setup. Independent boot and peripheral tests are pending. |

## Tang Primer 25K PMOD setup

Use the same PMOD layout as **SNESTang**. With the dock powered off, match the module orientation in the [Tang Primer 25K setup photo](https://github.com/nand2mario/snestang/blob/main/doc/images/primer25k_setup.jpg).

| Dock position | SNESTang module |
| --- | --- |
| Closest to USB-A | Tang DVI (HDMI output) |
| Middle | Controller PMOD (DS2 or SNES) |
| Opposite end | TF-Card (microSD) |

Use the [SNESTang guide](https://github.com/nand2mario/snestang/blob/main/doc/installation.md) for physical placement only. Skip its firmware programming steps. FigTroniX 286 peripheral support, including controller input, remains unverified.

## DOS622.VHD and MS-DOS 6.22

The board owner reports the following working setup.

| Item | Requirement |
| --- | --- |
| SD card | 2,048 MB (2 GB), formatted as **FAT16** |
| Disk image | A **DOS-bootable VHD** |
| Exact filename | `DOS622.VHD` |

Copy the VHD onto the FAT16 card as a file. The 2,048 MB figure refers to the card capacity. No specific VHD size was reported.

Supply your own licensed DOS image. The [GOLD release](https://github.com/KD5VMF/FigTroniX-286-for-Tang-Primer-25K/releases/tag/v1.0.0-GOLD) includes the flash backup and checksum manifest only. See [DOS disk preparation](docs/recovery.md#dos-disk-preparation) for setup checks.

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

## License

The [MIT License](LICENSE) covers original FigTroniX 286 contributions, including the documentation and Linux verification script. The recovered GOLD binary is excluded because its embedded IP and ROM provenance remain unresolved. Third-party materials, including MS-DOS, retain their own terms.
