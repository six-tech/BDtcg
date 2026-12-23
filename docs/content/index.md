---
title: BDtcg
description: DTCG 2025.10 design-token runtime for Blood — pure core, 14-space CSS Color 4 math, typed projection, 2-stage codegen, and opt-in sandboxed JS/TS expressions via BJs.
eyebrow: Design tokens for Blood
headline: DTCG 2025.10 tokens, resolved in pure Blood.
lede: >-
  BDtcg parses DTCG 2025.10 token files and resolver documents, applies themes and modifiers,
  resolves aliases and JSON Pointers, validates every value strictly, and projects tokens into
  Blood structs — with zero unsafe and zero I/O in the core package.
install: |-
  cargo build --release --manifest-path BJs/boxc/native/Cargo.toml
  blood test --release --all-reaching BDtcg/bdtcg
facts:
  - { label: Conformance, value: "250/250 DTCG 2025.10" }
  - { label: Core caps, value: "caps: [] (pure Blood)" }
  - { label: Color math, value: "14 CSS Color 4 spaces" }
  - { label: Safety, value: "0 unsafe in .blood" }
  - { label: Expressions, value: "BJs (QuickJS-NG + OXC)" }
  - { label: Codegen, value: "27/27 rules + .d.ts" }
heroTitle: theme.blood
heroLang: blood
heroCode: |
  let runtime = bdtcg.DtcgRuntime.from_json(
      "tokens.json",
      r#"{
        "color": {
          "$type": "color",
          "brand": { "$value": { "colorSpace": "srgb", "components": [0.2, 0.4, 0.9] } },
          "action": { "$value": "{color.brand}" }
        }
      }"#,
  )?

  provide { bdtcg.ExprHook.Disabled } {
      let .Ready(tokens) = runtime.resolve([])? else { return () }
      let .Some(action) = tokens.get_view("color.action") else { return () }
      assert action.token_type == .Some("color")
  }
features:
  - title: Full DTCG 2025.10 format
    text: Nested groups, $type inheritance, $root tokens, $extends merging, and metadata exposed on every resolved token and group — passing all 250 official corpus fixtures.
    link: ./docs/token-documents.md
  - title: Resolvers and modifiers
    text: Sets, modifiers with named contexts and defaults, resolutionOrder, inline resolvers, fragments, and case-insensitive selection matching merged into one structure.
    link: ./docs/resolvers-and-modifiers.md
  - title: 14-space CSS Color 4 & strict validation
    text: All 13 core DTCG types plus opt-in extensions validated strictly after alias resolution, with Color conversions, gamut clamping, contrast, mixing, and hex I/O.
    link: ./docs/value-types.md
  - title: Lazy loading with zero core I/O
    text: resolve returns Ready or Missing(requests) for active contexts only. Validate references with LocalReferencePolicy and load documents from any source.
    link: ./docs/document-loading.md
  - title: Typed projection and bdtcg_gen codegen
    text: Hand-write DtcgTokens and FromDtcgValue impls or run bdtcg_gen over blood --json map output to emit *_gen.blood and .d.ts declarations with 27 validation rules.
    link: ./docs/codegen.md
  - title: Swappable JS/TS expressions via BJs
    text: Compute tokens via $extensions["dxn.dtcg.expressions"] over pure bjs.JsEngine and bjs.TsCompiler services, backed by QuickJS-NG and OXC today and ready for bibex later.
    link: ./docs/expressions.md
next:
  - { title: Get started, text: "Set up the paired workspace and resolve your first document.", link: ./docs/getting-started.md }
  - { title: Token documents, text: "Merging, $type inheritance, $root, $extends, and export.", link: ./docs/token-documents.md }
  - { title: Expressions, text: "Sandboxed JS/TS, ES modules, native hooks, and color builtins.", link: ./docs/expressions.md }
  - { title: Conformance, text: "250/250 official fixtures, extensions, and explicit non-goals.", link: ./docs/conformance.md }
---

## Pure core, explicit capabilities

`bdtcg` keeps `caps: []` — no file system, no network, no environment reads, and no C code. Host
effects are confined to tests and `bdtcg_gen`, while JavaScript/TypeScript execution lives in the
opt-in `bdtcg_expressions` companion package over [`BJs`](https://github.com/six-tech/BJs).

```text
JSON strings ──provide──► DocumentCatalog
                               │
                               ▼
          discovery (resolutionOrder + selection) ──► Missing(requests)
                               │
                               ▼
          flatten -> aliases & pointers -> $type -> validation (-> ExprHook)
                               │
                               ▼
          ResolvedTokens (SHA-256 fingerprint) ──► TypedValue / DtcgTokens
```

## Verify the workspace

Run from the parent directory containing `workspace.blood`, `BDtcg/`, and `BJs/`:

```bash
cargo build --release --manifest-path BJs/boxc/native/Cargo.toml
blood check BDtcg/bdtcg BDtcg/bdtcg_gen BDtcg/bdtcg_expressions
blood lint BDtcg/bdtcg BDtcg/bdtcg_gen BDtcg/bdtcg_expressions
blood test --release --all-reaching BDtcg/bdtcg
blood test --release --all-reaching BDtcg/bdtcg_gen
blood test --release --all-reaching BDtcg/bdtcg_expressions
```

See [Getting started](./docs/getting-started.md) for the `workspace.blood` snippet and platform
library path notes.
