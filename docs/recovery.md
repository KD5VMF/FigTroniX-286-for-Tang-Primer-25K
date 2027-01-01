# Installation, operation and recovery

## Install the archive on Linux

Use a clean directory on a trusted machine. Install Git, Bash, GNU coreutils and diffutils through your distribution. Clone the public repository with Git.

```bash
umask 077
git clone https://github.com/KD5VMF/FigTroniX-286-for-Tang-Primer-25K
cd FigTroniX-286-for-Tang-Primer-25K
git switch --detach v1.0.0-GOLD
./scripts/verify.sh
```

Alternatively, download both release assets into an empty directory. From that directory run `sha256sum --check --strict SHA256SUMS` and compare the manifest with the digest in the [capture report](../reports/capture.md). With a checkout available, run `./scripts/verify.sh /path/to/downloads` from its root for both checks.

## DOS disk preparation

1. Use a working copy of a bootable MS-DOS 6.22 virtual hard disk made from your own licensed media. Keep the master image backed up separately.
2. Use the filename `DOS622.VHD`. Check for hidden or doubled extensions such as `DOS622.VHD.vhd`. Renaming a ZIP, ISO or the GOLD binary does not create a bootable VHD.
3. If available, test the copy in a compatible virtual machine. Reaching a DOS prompt and running `VER` checks the guest installation. It does not confirm compatibility with this FPGA.

**Still unverified on GOLD** — automatic filename lookup, microSD filesystem and directory, fixed versus dynamic VHD support, disk geometry and size limits. Preserve any known-working card layout. Do not reformat a card based on assumptions. The GOLD checksum covers only the SPI NOR image.

## Operate without disturbing the board

No device connection is required to use this archive. Leave a running board powered and its connections unchanged. Record any existing display, indicator or boot messages and the attached modules. A JTAG response alone cannot confirm BIOS execution. No validated startup sequence, keyboard mapping, display cable or boot medium has been identified.

## Recover a damaged local copy

1. Retain the suspect file separately. Download both assets again into a fresh directory.
2. Run the verifier against that directory. Stop on any error.
3. Copy the verified pair to separate offline storage and verify the destination again. Keep the original capture immutable.

## Hardware backup procedure

The following describes the recorded method for a separately authorized maintenance window. **Readback interrupts the running configuration.** It clears volatile SRAM and can lose an SRAM-only design. Establish that the board can safely stop, the flash is idle and recovery is possible before starting. Obtain explicit approval for both interruptions. Do not run this during normal archive verification.

1. Check the target and debugger identity against the [hardware report](../reports/hardware.md). For the recorded setup, `openFPGALoader -b tangprimer25k --detect` reported one GW5A-25. Stop on any discrepancy.
2. Use a new empty directory outside this repository. The recorded command for one pass was `openFPGALoader -b tangprimer25k -v --dump-flash --file-size 8388608 flash_read_1.bin`. Keep the log. Never add `-f`, which selects flash writing.
3. Check for successful completion, JEDEC ID and exact length. Confirm the board is ready before repeating with a new filename, `flash_read_2.bin`.
4. Run `cmp flash_read_1.bin flash_read_2.bin` and `sha256sum flash_read_1.bin flash_read_2.bin`. Require identical bytes and hashes. A matching pair with a different GOLD digest is a separate capture. Preserve it separately.
5. Check post-reload behavior independently. Record any discrepancy without retrying automatically.

## Restoration boundary

No hardware restore or installation has been validated. Do not rename this raw image to `.fs` or load it as an SRAM bitstream. Before considering a restore, establish the board revision, flash geometry, image layout and recovery path on a spare device. Obtain separate authorization for any programming. This release supplies no writer.
