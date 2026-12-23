---
title: Resolvers and modifiers
description: DTCG 2025.10 resolver documents, sets, modifiers, contexts, resolutionOrder, and case-insensitive selection.
group: Resolution
order: 50
---

Resolver documents declare which token sets to merge and which modifier contexts can be switched at
run time.

## Strict 2025.10 validation

`resolver_definition.blood` enforces:

- Exact `version == "2025.10"`
- Allowed member keys including `$schema`, `$defs`, and `$extensions` (exposed via
  `resolver_extensions()` and `DtcgRuntime.root_extensions()`)
- At least two contexts per modifier
- Non-empty `resolutionOrder` (forbidding self-reference `#/resolutionOrder`)

## Merging and selections

All active sources merge into one structure in `resolutionOrder`. Later sources replace earlier
tokens with the same path while groups merge recursively. Selection keys and context values match
case-insensitively:

```blood
let .Ready(dark) = runtime.resolve([("Theme", "Dark")])? else { return () }
```

Use `DtcgRuntime.modifiers()`, `selection_space()`, and `normalize_selection(...)` to enumerate
valid combinations (`SelectionSpace` odometer, bounded by `RuntimeLimits.max_selections = 1_024`).
