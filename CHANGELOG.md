# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.3](https://github.com/six-tech/BDtcg/compare/v0.1.2...v0.1.3) - 2026-12-24

### Fixed

- *(bdtcg, bdtcg_gen)* rename benchmark files to `*_benches_tests.blood` so external `caps: []` consumers skip `std.perf.Bencher` benchmarks during `blood check`

## [0.1.2](https://github.com/six-tech/BDtcg/compare/v0.1.1...v0.1.2) - 2026-12-24

### Fixed

- *(bdtcg_expressions)* use GitHub Git deps for BJs@v0.1.3 with prebuilt native libraries

## [0.1.1](https://github.com/six-tech/BDtcg/compare/v0.1.0...v0.1.1) - 2026-12-24

### Other

- *(bdtcg)* add @budget(max_heap_allocs: 0) proofs and move-based runtime.flatten_active
- *(bdtcg)* zero-clone direct buf validation in resolver_definition.blood (-165 to -330 allocs/resolve)
- *(bdtcg)* zero-alloc fast paths and byte-slice scanning in json_pointer.blood
- *(bdtcg)* zero-clone BorrowedDepCollector and move extraction in resolve_affected (-870 KB)
- *(bdtcg)* pre-size ResolvedTokens Vecs in build_resolved_tokens (-274 KB/resolve)
- *(bdtcg)* single-pass validate_group/validate_token/validate_name and O(1) TokenType.from_name
- *(bdtcg)* zero-clone view-based root walk in Flattener eliminating root tree clone
- *(bdtcg)* O(1) zero-alloc Vec.items transfer in JsonObject.into_value and json_object_from_owned
- *(bdtcg)* zero-alloc is_device_name_bytes and fast path in normalize_resource_path
- *(bdtcg)* use stack digest_hex, pre-sized fingerprint buffer, and move convert_groups
- *(bdtcg)* add move-based flatten_sources_owned eliminating source tree clones
- *(bdtcg)* fast-path SourceOccurrence.overlay when no sibling overrides exist
- *(bdtcg)* inspect JSON object buf directly in whole_token_reference
- *(bdtcg)* move RawToken out of TokenResolver.raw instead of cloning
- *(bdtcg)* add zero-alloc static-literal move fast path in TokenResolver.resolve_value
- *(bdtcg)* early-break populated prefix walk and move kept groups in flatten_sources
- *(bdtcg)* fast-path canonical integer formatting in write_canonical_number
- *(bdtcg)* use zero-alloc stack sort in write_canonical_json
- *(bdtcg)* replace is_exact_object + get_view with single-pass field-indexed validators
- *(bdtcg)* add single-pass strict parsers for composite types in values.blood
- *(bdtcg)* single-pass validated parsing for color/dimension/duration in TypedValue.from_resolved
- *(bdtcg)* use borrowed string views, direct ColorSpace.from_name, and pre-sized Vecs in values.blood
- *(bdtcg)* move resolved tokens and groups in build_resolved_tokens_owned
- *(bdtcg)* fast-path norm_hue, direct Color.lighten, and inline leaf math
- *(bdtcg)* compute clipped linear-sRGB luminance directly in Color.contrast
- *(bdtcg)* use stack SSO buffer in Color.to_hex and Color.from_hex
- *(bdtcg)* single-pass bitmask is_exact_object and const key tables
- *(bdtcg)* extract token values by move in Flattener.emit
- *(bdtcg)* use move-based json_object_from_owned in Merger
- *(bdtcg)* add move-based json_object_from_owned for Flattener child groups
- *(bdtcg)* move child groups via ContentRef.Owned in Flattener
- *(bdtcg)* traverse JSON object/list bufs directly in TokenResolver.resolve_value
- *(bdtcg)* cache parsed JSON AST inside DocumentCatalog entries
- *(bdtcg)* borrow DocumentCatalog in Discovery instead of cloning
- *(bdtcg)* skip normalize_json_last_wins rebuild when keys are unique
- *(bdtcg)* avoid cloning group subtree for extends lookup in Flattener
- *(bdtcg)* replace O(N^2) to_document recursion with flat ExportNode arena
- *(bench)* add performance and memory benchmark suite across workspace
- *(bdtcg_expressions)* direct buf extraction in standalone.blood and modules.blood
- *(bdtcg_expressions)* fast ASCII byte-slice scanning in nesting.blood
- *(bdtcg_expressions)* direct buf JSON builders and zero-wrapper model decoding in builtins.blood (-64 allocs, -64 copies)
- *(bdtcg_expressions)* O(1) is_js_reserved_word and zero-clone buf extraction in format.blood (-1248 allocs, -704 copies)
- *(bdtcg_expressions)* zero-clone Session.evaluate, stack short_hex16, and owned convert_result_json (-690 allocs)
- *(bdtcg_expressions)* static builtin dispatch and lazy builtin init in ExprHook.Live (-1.35 MB, -1645 allocs)
- *(bdtcg_expressions)* eliminate duplicate discovery and flatten in resolve_with_expressions (-1466 allocs, -341 KB)
- *(bdtcg_gen)* pre-sized zero-interpolation streaming in emit_dts.blood (32 total emit allocs, -98.4%)
- *(bdtcg_gen)* pre-sized zero-interpolation streaming in emit_module.blood (-92% total emit allocs)
- *(bdtcg_gen)* zero-interpolation streaming emission in emit_tokens.blood (-43% allocs)
- *(bdtcg_gen)* O(1) reserved/model dispatch, ASCII fast path, and zero-alloc camel_case in validate.blood
- *(bdtcg_gen)* O(1) field push, zero-copy line scan, and byte slices in scanner.blood (-52% allocs, -83% copies)

## [0.1.0](https://github.com/six-tech/BDtcg/releases/tag/v0.1.0) - 2026-12-23

### Added

- *(bdtcg)* port catalog, flatten, resolver, runtime, and 250/250 corpus
- *(bdtcg)* port foundation, json_ext, values, 14-space color math, and fixture harness
- *(bdtcg)* scaffold workspace, manifests, LF fixtures, and sha256 vector tests
- *(bdtcg_expressions)* port expression runtime, 159 tests, and CI
- *(bdtcg_gen)* add 2-stage codegen CLI and 27 compile-fail rules

### Fixed

- *(bdtcg)* close core DTCG parity gaps and restore full test parity
- *(bdtcg_expressions)* close full expression runtime, rounding, wrapper, and parity gaps
- *(bdtcg_gen)* full recursive codegen, scanner hardening, and real-bdtcg e2e tests
- *(bdtcg_gen)* align emit_module with NativeModule fn-pointer API
