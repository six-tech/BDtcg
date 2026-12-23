---
title: Getting started
description: Set up the BDtcg and sibling BJs Blood workspace and resolve your first DTCG 2025.10 token document.
group: Start
order: 10
---

`BDtcg` is a three-package Blood `0.0.19` workspace ported from `dXn.Dtcg` v1.4.0:

- `bdtcg` — pure DTCG 2025.10 core (`caps: []`)
- `bdtcg_expressions` — opt-in JS/TS computed tokens via `BJs`
- `bdtcg_gen` — two-stage codegen and validation CLI

## Workspace layout

Blood `0.0.19` resolves cross-repository `.Path` dependencies through a shared ancestor
`workspace.blood`. Place `BDtcg` and `BJs` side by side:

```text
ws/
├── workspace.blood
├── BJs/
└── BDtcg/
```

Create `ws/workspace.blood`:

```blood
Workspace {
    members: [
        "BJs/bjs"
        "BJs/bquickjs"
        "BJs/boxc"
        "BDtcg/bdtcg"
        "BDtcg/bdtcg_expressions"
        "BDtcg/bdtcg_gen"
    ]
}
```

## Build prerequisites

- `bdtcg` and `bdtcg_gen` require only Blood `0.0.19` (plus Clang 16+ for native builds).
- `bdtcg_expressions` also requires Rust stable to build `BJs/boxc/native`:

```bash
cargo build --release --manifest-path BJs/boxc/native/Cargo.toml
```

When running native tests that load `boxc_native`, add the `cdylib` directory to the dynamic
loader path:

- **Linux:** `export LD_LIBRARY_PATH="${PWD}/BJs/boxc/native/target/release${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"`
- **macOS:** `export DYLD_LIBRARY_PATH="${PWD}/BJs/boxc/native/target/release${DYLD_LIBRARY_PATH:+:${DYLD_LIBRARY_PATH}}"`
- **Windows PowerShell:** `$env:PATH = "BJs\boxc\native\target\release;$env:PATH"`

## Resolve a document

`DtcgRuntime.resolve` declares `needs { bdtcg.ExprHook }`. Provide `bdtcg.ExprHook.Disabled` when
evaluating tokens without JS/TS expressions:

```blood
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
    let .Ready(tokens) = runtime.resolve([])? else {
        return ()
    }
    let .Some(action) = tokens.get_view("color.action") else {
        return ()
    }
    assert action.token_type == .Some("color")
}
```

To enable computed tokens, use `bdtcg_expressions.resolve_with_expressions` under
`provide { bquickjs.QuickJs, boxc.TsCompiler.Oxc, bdtcg_expressions.NativeCallHook.None }`. See
[Expressions](./expressions.md).

## Next steps

- [Token documents](./token-documents.md) — merging, `$type`, `$root`, `$extends`, and export
- [Resolvers and modifiers](./resolvers-and-modifiers.md) — themes and `resolutionOrder`
- [Typed projection](./typed-projection.md) and [Codegen](./codegen.md)
