---
title: Errors, limits, and diagnostics
description: DtcgError, redacted DtcgDiagnostic classification, RuntimeLimits defaults, and wall-clock bounds.
group: Reference
order: 110
---

## Structured errors and diagnostics

`DtcgError` is a closed 17-variant enum (`error.blood`). Call `err.diagnostic()` or
`err.diagnostic_code()` to project any error into a redacted `DtcgDiagnostic`:

- 15 `DtcgDiagnosticCode` variants
- 15 `ExpressionDiagnosticKind` variants
- 6 `DtcgDiagnosticDetail` variants
- Secret/raw runtime values are redacted, while authored `" at line L, column C"` positions are
  preserved (`classify_and_redact_expression_message`).

## Default `RuntimeLimits`

| Limit | Default |
| --- | --- |
| `max_documents` | `256` |
| `max_reference_depth` | `64` |
| `max_alias_depth` | `64` |
| `max_value_nodes` | `4_000_000` |
| `max_tokens` | `100_000` |
| `max_selections` | `1_024` |
| `MAX_PATH_DEPTH` (fixed) | `128` |
| `MAX_VALUE_DEPTH` (fixed) | `128` |

`source_reference_bounds_tests.blood` enforces `< 2s` / `< 5s` wall-clock bounds in `--release`
using real `std.sys.Clock.Live` timers.
