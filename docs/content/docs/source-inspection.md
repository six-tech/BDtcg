---
title: Source inspection
description: Editor-tooling APIs for origins, structure checks, document references, and non-mutating previews.
group: Tooling
order: 90
---

`bdtcg` exposes read-only tooling APIs on `DtcgRuntime` for editors, linters, and refactoring
commands:

- `discover_active(selection)` / `discover_all()` — list `SourceOccurrence` entries with origins
- `flatten_active(selection)` — inspect the merged structure before alias expansion
- `source_references()` — list every document reference (`SourceReference`) for safe file moves
- `check_structure(...)` / `validate_complete()` / `validate_source(value)` — validate resolver
  structure and document completeness
- `inspect_source(source, selection)` — expand an inline source definition
- `preview_source(source, selection)` / `preview_occurrence(occ, selection)` — evaluate unsaved
  sources without mutating `DocumentCatalog`

Expression-aware variants (`preview_source_with_expressions`, `preview_occurrence_with_expressions`,
`validate_complete_with_expressions`) live in `bdtcg_expressions`.
