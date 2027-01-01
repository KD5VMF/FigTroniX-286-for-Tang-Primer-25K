# Troubleshooting

| Symptom | Check | Action |
| --- | --- | --- |
| Private repository returns 404 | Run `gh auth status` and check the account | Sign in with the authorized account. Keep access tokens private. |
| Verification cannot find a file | Check spelling, capitalization and directory | Place the two assets side by side. Pass the directory to the verifier. |
| Wrong length | Run `stat -c %s FigTroniX-286-GOLD.bin` | Expect 8388608. Download the binary asset again if you saved an HTML page or a partial file. |
| Manifest differs | Check the release tag and line endings | Retrieve the original manifest. Never regenerate it from suspect bytes. |
| Hash mismatch | Compare against the recorded GOLD digest | Quarantine the copy and verify a separate download. |
| Debugger absent or inaccessible | Inspect `lsusb -d 0403:6010` and device permissions | Ask the host administrator for scoped USB access. Avoid unplugging a live board. |
| Unexpected ID or incomplete dump | Preserve logs and files | Stop. Check target selection and flash capacity before any further authorized work. |
| JTAG works but no video appears | Check documented wiring and any prior boot observations | Treat application state as unknown. Avoid speculative resets, rewiring or programming. |
