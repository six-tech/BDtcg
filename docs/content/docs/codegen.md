---
title: Codegen (bdtcg_gen)
description: Two-stage Blood codegen CLI powered by blood --json map emitting DtcgTokens impls, NativeModule builders, .d.ts declarations, and 27 validation rules.
group: Tooling
order: 100
---

Blood `0.0.19` does not have user-defined `@derive` proc-macros. Instead, `bdtcg_gen` reads
symbol metadata from `blood --json map --sig --docs` and `blood --json map --all`, merges doc-tag
annotations from source files, validates every rule, and emits deterministic Blood and TypeScript
files.

```text
annotated .blood source ──► blood --json map (--sig --docs / --all)
                                   │
                                   ▼
                        bdtcg_gen scanner + validate (27 rules)
                                   │
                                   ▼
            *_gen.blood (DtcgTokens / NativeModule) + *.d.ts
```

## Supported tags

- `/// @dtcg_tokens(root: "...")`
- `/// @dtcg_component_tokens(root: "...", id: "...")`
- Field tags: `/// @dtcg(path: "..." | rename: "..." | with: "..." | nested | rest)`
- `/// @expression_module(specifier: "...")` and `/// @expression(name: "...", ts: "...")`

## NativeModule code emission

Because Blood `0.0.19` forbids storing capturing closures in structs or enums, `emit_module.blood`
emits named non-capturing wrapper functions (`priv fn __bdtcg_wrap_<Owner>_<export>`) decoding
arguments with `bdtcg_expressions.native_arg_*` and passing them to
`NativeModule.function(name, __bdtcg_wrap_<Owner>_<export>)`.

## 27 compile-fail validation rules

`bdtcg_gen/src/validate.blood` defines a closed `CodegenError` enum enforcing all 27 upstream
`trybuild` rules verbatim:

- **19 `dxn_dtcg_derive` rules:** `enum_input`, `tuple_struct`, `field_duplicate_key`,
  `field_flag_with_value`, `field_nested_with`, `field_path_rename`, `field_rest_nested`,
  `field_rest_path`, `field_rest_rename`, `field_rest_with`, `field_root_key`, `field_unknown_key`,
  `field_unparsable_with`, `struct_duplicate_key`, `struct_id_on_tokens`, `struct_nested_flag`,
  `struct_rest_flag`, `struct_unknown_key`, `struct_with`.
- **8 `expression_module` rules:** `async_fn`, `generic`, `invalid_name`, `missing_specifier`,
  `receiver`, `reserved_name` (all **48** upstream JS reserved words), `unknown_key`,
  `unknown_module_key`.

## CLI usage

```bash
bdtcg-gen generate <dir> [--out <file>] [--dts <file>] [--check]
```

Pass `--check` in CI to fail on stale generated files.
