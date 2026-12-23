---
title: Aliases and references
description: Curly-brace token aliases, RFC 6901 JSON Pointer $ref references, cycle detection, and bounds.
group: Format
order: 30
---

`BDtcg` resolves both forms of DTCG 2025.10 references iteratively (no unbounded recursion) against
the single merged structure built by `flatten_sources`.

## Curly-brace aliases

`{group.token}` aliases work in every position allowed by the 2025.10 format: whole token values
and nested composite members (such as a border's color or a shadow's offset). Aliases are checked
against `RuntimeLimits.max_alias_depth` (default `64`) and validated for cycles and effective type
compatibility after resolution.

## JSON Pointer `$ref`

RFC 6901 pointers (`json_pointer.blood`) support escaping (`~0` for `~`, `~1` for `/`) and work at
any depth inside resolver documents and token documents. `token_resolution` tracks pointer
memoization and cycles using explicit monotonic `u64` document IDs assigned per resolution (zero
raw-pointer hashing).

:::note Reference policy
Remote URLs, absolute paths, drive prefixes, and `..` escapes are rejected by `ResourceId` and
`LocalReferencePolicy`. See [Document loading](./document-loading.md).
:::
