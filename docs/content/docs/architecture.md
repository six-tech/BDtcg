---
title: Architecture and verification
description: Package boundaries, capability isolation, zero-unsafe guarantee, and Blood 0.0.19 verification commands.
group: Reference
order: 140
---

## Package boundaries

- `bdtcg` (`caps: []`, `test_caps: [.Fs, .Env, .Stdio, .Clock]`): pure DTCG core, 14-space Color 4
  math, typed projection traits, and `service ExprHook default ExprHook.Disabled`.
- `bdtcg_expressions` (`caps: []`, `test_caps: [.Fs, .Env, .Stdio]`): expression format, nesting
  scanner, built-ins, ES module graph (iterative Tarjan SCC), `.d.ts` renderer, `ExprHook.Live`,
  and standalone evaluator over `needs { bjs.JsEngine, bjs.TsCompiler }`.
- `bdtcg_gen` (`caps: [.Fs, .Env, .Process, .Stdio]`): two-stage CLI ingesting `blood --json map`
  output and emitting `*_gen.blood` + `.d.ts`.

## Verification commands

From the ancestor directory containing `workspace.blood`, `BJs/`, and `BDtcg/`:

```bash
cargo build --release --manifest-path BJs/boxc/native/Cargo.toml
blood check BDtcg/bdtcg BDtcg/bdtcg_gen BDtcg/bdtcg_expressions
blood lint BDtcg/bdtcg BDtcg/bdtcg_gen BDtcg/bdtcg_expressions
blood test --release --all-reaching BDtcg/bdtcg
blood test --release --all-reaching BDtcg/bdtcg_gen
blood test --release --all-reaching BDtcg/bdtcg_expressions
```

Every `.blood` file in `BDtcg` and `BJs` contains zero `unsafe` keywords and zero `std.Unsafe`
calls.
