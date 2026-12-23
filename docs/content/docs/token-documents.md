---
title: Token documents
description: DTCG 2025.10 groups, $type inheritance, $root tokens, $extends merging, metadata, and document export.
group: Format
order: 20
---

Token documents follow the W3C DTCG 2025.10 format specification. `BDtcg` preserves JSON member
insertion order and uses last-key-wins semantics on duplicate keys (`json_ext.parse_json_last_wins`),
matching `serde_json` with `preserve_order`.

## Groups, tokens, and `$type` inheritance

- A **token** is an object containing `$value`.
- A **group** is an object without `$value` containing child tokens or groups.
- `$type` set on a group applies to descendant tokens that do not declare their own `$type`.
- Own token `$type` overrides an inherited whole-token reference `$type`, which overrides group
  `$type` (Format §5.2.2).

## `$root` tokens

A group may define a `$root` token alongside child tokens. Its path keeps `.$root` explicitly so
it never collides with child names, while sibling tokens can alias it cleanly.

## `$extends` merging

`flatten_sources` expands `$extends` iteratively with memoization, dependency ordering, and cycle
detection (bounded by `MAX_PATH_DEPTH = 128`). When multiple sources are active:

- Groups merge recursively, including group `$extensions`.
- A later token with the same path replaces the earlier token whole.
- Root `$schema` is stripped via `shift_remove` during flattening.

## Metadata and export

Every `ResolvedToken` exposes:

- `path`, `token_type`, `authored_value`, `value`, and optional `snapshot` (when computed by an
  expression)
- `description`, `deprecated` (`Deprecation.NotDeprecated`, `.Deprecated`, or
  `.DeprecatedWithReason { reason }`), `extensions`, and `source` (`ResourceId`)

`ResolvedTokens.to_document` exports a resolution back as a plain DTCG token document with explicit
types and resolved values — verified to round-trip across **93/93** positive format fixtures.
