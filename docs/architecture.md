# Hardware and architecture

## Configuration path

The SIPEED USB debugger exposes an FT2232 interface. JTAG identified one Gowin GW5A-25. During readback, openFPGALoader used the FPGA to access the external SPI NOR. The loader cleared volatile configuration SRAM for access and requested a reload when finished.

```text
Linux host ── USB ── SIPEED debugger ── JTAG ── GW5A-25 ── SPI ── NOR
                                               │                 │
                                      volatile configuration   GOLD capture
```

The image spans offsets `0x000000–0x7FFFFF` inclusive. It does not capture live FPGA state, external RAM or separate storage media. An FPGA part ID identifies the silicon. It cannot establish which processor or peripherals a bitstream implements.

## Board specifications

[Sipeed’s Tang Primer 25K reference](https://wiki.sipeed.com/hardware/en/tang/tang-primer-25k/primer-25k.html) describes a GW5A-LV25MG121 device, 64 Mbit NOR and a dock with three PMOD connectors and a 40-pin SDRAM expansion interface. The package marking, dock revision and installed expansion modules were not inspected. On-chip block RAM, configuration SRAM, external SDRAM and SPI NOR serve distinct purposes. Flash capacity gives no measure of guest RAM.

## 80286 reference and validation plan

The [Intel 80286 programmer’s reference](https://bitsavers.trailing-edge.com/components/intel/80286/210498-005_80286_and_80287_Programmers_Reference_Manual_1987.pdf) describes a 16-bit x86 processor with segmented addressing. Real mode provides the original 1 MiB address space. Protected mode uses descriptors and supports up to 16 MiB of physical addressing. These are reference characteristics. No CPU implementation has been established for GOLD.

| Subsystem | Unknown today | Evidence needed |
| --- | --- | --- |
| CPU | Core identity, clock, instruction coverage and protected mode | Design records or controlled instruction and mode tests |
| Memory | RAM population, bus timing, address decoding and usable size | Module markings, memory map and safe diagnostics on a separate test system |
| Video | Connector routing, electrical levels, text or graphics modes | Pin constraints and measured output timing before attaching a display |
| Storage | Controller implementation and compatibility beyond the [owner-reported FAT16 setup](recovery.md#dos-disk-preparation) | Wiring records and a boot trace using expendable media |
| BIOS | ROM location, vendor, version and POST behavior | Lawfully obtained ROM reference, hash or captured boot diagnostics |

These are proposed checks. No peripheral pinout, disk format or BIOS image is inferred from the project name.
