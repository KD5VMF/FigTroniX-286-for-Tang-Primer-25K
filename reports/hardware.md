# Hardware identification report

**Session date • 2027-01-01 UTC** (capture host clock)

| Observation | Recorded result |
| --- | --- |
| USB debugger | SIPEED FT2232 family, USB VID/PID `0403:6010` |
| Loader | openFPGALoader v0.12.0, board profile `tangprimer25k` |
| JTAG chain | One device, index 0, 6 MHz, 8-bit instruction register |
| Silicon | Gowin GW5A-25, `0x0001281B` |
| SPI identification and both passes | `0B 40 17` with trailing byte `0B` |
| Before each pass | First FPGA status sample `0x70026020` |
| After second reload request | JTAG returned the same device ID |

The [Qualcomm flash table, page 11](https://docs.qualcomm.com/doc/80-WL740-5/80-WL740-5_REV_AH_QCC74x_Hardware_Training_Guide.pdf#page=11) associates this JEDEC ID with XTX XT25F64B, 64 Mbit. Exact package markings were not checked. Loader output reported the ID bytes without naming a model.

During initial identification a mistaken frequency option selected write mode. The loader failed opening the input before programming. The corrected one-byte probe and two full reads used dump mode. The SRAM clear messages refer to volatile configuration. No flash programming or erase was observed. JTAG was responsive afterward. Application behavior was not tested.

Evidence summarized from local USB enumeration, initial and final JTAG logs, identification log and both capture logs. Host-specific logs stay outside the repository.
