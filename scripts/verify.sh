#!/usr/bin/env bash
# Verify a checkout or an extracted pair of release assets. No hardware access.
set -euo pipefail
if (( $# > 1 )); then
    echo "Usage: $0 [directory-containing-release-assets]" >&2
    exit 2
fi
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
cd -- "${1:-$root/firmware}"
image=FigTroniX-286-GOLD.bin
expected=8143ac101cbadede686f2c4380d5ab239dc7f7c47f14944338b7401c475af249
fail() { echo "Verification failed: $1" >&2; exit 1; }
[[ -f $image && -r $image ]] || fail "missing or unreadable $image"
[[ -f SHA256SUMS && -r SHA256SUMS ]] || fail "missing or unreadable SHA256SUMS"
[[ $(stat -Lc %s "$image") == 8388608 ]] || fail "expected exactly 8388608 bytes"
printf '%s  %s\n' "$expected" "$image" | cmp -s - SHA256SUMS || fail "manifest differs from the GOLD record"
sha256sum --check --strict SHA256SUMS
