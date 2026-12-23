---
title: DTCG 2025.10 conformance
description: 250/250 official W3C DTCG 2025.10 fixtures, 93/93 export and typed checks, value extensions, and explicit non-goals.
group: Reference
order: 120
---

`BDtcg` tracks upstream `dXn.Dtcg` v1.4.0 (`0dcd71f5`) and vendors the official DTCG 2025.10
conformance suite with LF-only bytes (0 `\r` bytes across all 253 files under `2025.10/`).

## Verified parity

| Suite | Result |
| --- | --- |
| `official_test_suite_tests.blood` | **250/250** (`220` format + `30` resolver, `KNOWN_GAPS = []`) |
| `document_export_tests.blood` | **93/93** positive format round-trips |
| `typed_values_corpus_tests.blood` | **93/93** positive format conversions |
| `bdtcg` release total | **257/257** passed (`0` failed, `0` skipped, `0` refused) |
| `bdtcg_expressions` release total | **159/159** passed (`0` failed, `0` skipped, `0` refused) |
| `bdtcg_gen` release total | **36/36** passed (`27/27` UI rules, `48/48` JS reserved words) |

## Explicit non-goals

Matching upstream `docs/12-conformance.md`:

- No remote or absolute `$ref` URIs
- No JSONC / JSON5
- No case-collision warnings
- No error aggregation
- No legacy non-`$` DTCG format
- No non-`2025.10` resolver versions
- No token deletion via override
- No `bibex` implementation yet (`bjs` reserves the drop-in seam)
- No `wasm32` test runner
