# GOLD integrity report

The recovery host recorded two independent full-range reads on 2027-01-01 UTC. Each reached 100% and reported completion. Both files were compared with `cmp`. The GOLD copy was independently checked against the second read.

| Object | Bytes | SHA-256 result |
| --- | ---: | --- |
| Pass 1 | 8,388,608 | Matches GOLD |
| Pass 2 | 8,388,608 | Matches GOLD |
| FigTroniX-286-GOLD.bin | 8,388,608 | Matches GOLD |

```text
8143ac101cbadede686f2c4380d5ab239dc7f7c47f14944338b7401c475af249
```

The release manifest covers only the distributed binary. The two acquisition files and original three-entry manifest remain with the local backup. Repeated reads establish reproducibility under the same readback conditions. They cannot prove the design’s provenance, completeness of external media or bootability.

## Prepublication review

The payload consists of the raw image, its manifest, project documentation and a Linux integrity checker. No vendor tools, external manuals or recovered source trees are bundled. Text-pattern checks found no identifiable credentials or explicit third-party license notices in the image. Encoded or compressed data can conceal content. Embedded core and BIOS rights have not been established. Public availability does not resolve those rights.
