---
title: Incremental resolution
description: Canonical SHA-256 fingerprints and atomic replace_json_and_resolve_affected with rollback.
group: Integration
order: 80
---

Design-token editors frequently modify one file at a time and want fast feedback without losing
consistency.

## SHA-256 fingerprints

`ResolvedTokens.fingerprint()` hashes the canonical sorted-key JSON encoding of all resolved
tokens in resolution order using Blood's `std.crypto.sha256` (verified against all four NIST FIPS
180-4 / RFC 6234 test vectors). Two resolutions with identical effective tokens and metadata produce
the same digest; any change alters the fingerprint.

## Atomic updates and rollback

`DtcgRuntime.replace_json_and_resolve_affected` replaces a document, re-resolves only changed
tokens and their transitive dependents, and rolls the catalog back completely if resolution errors
or returns `Resolution.Missing`. `provide_json_batch` is likewise atomic on failure.

When expressions are enabled, use
`bdtcg_expressions.replace_json_and_resolve_affected_with_expressions`.
