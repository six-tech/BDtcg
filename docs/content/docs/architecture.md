---
title: Architecture and verification
description: Package boundaries, desktop/iOS/Android/Web portability, prebuilt BJs binaries, and Blood 0.0.19 verification commands.
group: Reference
order: 140
---

## Package boundaries

- `bdtcg` (`caps: []`, `test_caps: [.Fs, .Env, .Stdio, .Clock]`): pure DTCG core, 14-space Color 4
  math, typed projection traits, and `service ExprHook default ExprHook.Disabled`. **0% Rust, 0% C.**
- `bdtcg_expressions` (`caps: []`, `test_caps: [.Fs, .Env, .Stdio]`): expression format, nesting
  scanner, built-ins, ES module graph (iterative Tarjan SCC), `.d.ts` renderer, `ExprHook.Live`,
  and standalone evaluator over `needs { bjs.JsEngine, bjs.TsCompiler }`.
- `bdtcg_gen` (`caps: [.Fs, .Env, .Process, .Stdio]`): two-stage CLI ingesting `blood --json map`
  output and emitting `*_gen.blood` + `.d.ts`. **0% Rust, 0% C.**

## Multi-platform matrix (desktop, iOS, Android, Web)

| Platform | `bdtcg` & `bdtcg_gen` | `bdtcg_expressions` (via `BJs`) |
| --- | --- | --- |
| **Linux / macOS / Windows** | Pure Blood (zero native deps) | Prebuilt `boxc_native` + `bquickjs_shim` (`.so`/`.dylib`/`.dll`), fetched via `BJs/scripts/fetch-native.*` with SHA-256 verification (no Rust needed) |
| **iOS (`ios-arm64`, `ios-sim-arm64`)** | Pure Blood `staticlib` (`--emit staticlib`) | Prebuilt `libboxc_native.a` + `libbquickjs_shim.a` staticlibs (QuickJS-NG is interpreter-only, App Store safe) |
| **Android (`android-arm64`)** | Pure Blood via `ui.android` | Prebuilt NDK `libboxc_native.so` + `libbquickjs_shim.so` in `jniLibs/arm64-v8a/` (Blood `staticlib` does not target Android) |
| **Web (`wasm32-unknown-unknown`)** | Pure Blood `.wasm` (zero native deps) | Swap in a thin `bjs_web` host-import layer (`--allow-undefined`) using the browser's native JS engine instead of QuickJS-NG/POSIX `pthread` inside Wasm |

## Verification commands

From the ancestor directory containing `workspace.blood`, `BJs/`, and `BDtcg/`:

```bash
# Fetch prebuilt BJs native artifacts (zero Rust required)
./BJs/scripts/fetch-native.sh v0.1.0        # or .\BJs\scripts\fetch-native.ps1 -Tag v0.1.0

blood check BDtcg/bdtcg BDtcg/bdtcg_gen BDtcg/bdtcg_expressions
blood lint BDtcg/bdtcg BDtcg/bdtcg_gen BDtcg/bdtcg_expressions
blood test --release --all-reaching BDtcg/bdtcg
blood test --release --all-reaching BDtcg/bdtcg_gen
blood test --release --all-reaching BDtcg/bdtcg_expressions
```

Every `.blood` file in `BDtcg` and `BJs` contains zero `unsafe` keywords and zero `std.Unsafe`
calls.
