---
title: Expressions
description: Computed DTCG tokens in JavaScript and TypeScript over swappable BJs services, with ES modules, native hooks, and built-in color helpers.
group: Extensions
order: 130
---

With `bdtcg_expressions`, a token keeps a valid DTCG snapshot in `$value` while computing its
effective value via `$extensions["dxn.dtcg.expressions"]`:

```json
{
  "space": {
    "$type": "dimension",
    "base": { "$value": { "value": 4, "unit": "px" } },
    "large": {
      "$value": { "value": 16, "unit": "px" },
      "$extensions": {
        "dxn.dtcg.expressions": {
          "inputs": { "base": "{space.base}" },
          "js": "({ ...base, value: base.value * 4 })"
        }
      }
    }
  }
}
```

## Swappable `BJs` architecture

`bdtcg_expressions/src/` depends strictly on `needs { bjs.JsEngine, bjs.TsCompiler }` — zero
references to `bquickjs` or `boxc` appear in library code. Wire backends at the call site:

```blood
let expr_opts = bdtcg_expressions.ExpressionOptions.default()
provide { bquickjs.QuickJs, boxc.TsCompiler.Oxc, bdtcg_expressions.NativeCallHook.None } {
    let .Ready(tokens) = bdtcg_expressions.resolve_with_expressions(runtime, [], expr_opts)? else {
        return ()
    }
}
```

When Expo Ibex stabilizes (`bibex`), swapping to `provide { bibex.Ibex }` requires zero changes to
`bdtcg_expressions`.

## Sandbox defaults

- `step_budget = 1_000` (deterministic interrupt handler with single-retry draining)
- `memory_limit = 64 MiB` (counting allocator)
- `stack_limit = 256 KiB` (with uncatchable overflow instrumentation)
- `precision = Some(6)`
- No clock (`Date`), no `Math.random`, no `eval`/`Function`, no `Promise`/`queueMicrotask`,
  deep-frozen globals and inputs, 20-level RegExp nesting cap.

## Built-in and native modules

- `dxn.dtcg`: `px`, `rem`, `dimension`, `ms`, `s`, `duration`, `toPx`, `toMillis`, `round`,
  `clamp`, `isValid`.
- `dxn.dtcg/color`: `convert`, `mix`, `lighten`, `darken`, `withAlpha`, `toHex`, `fromHex`,
  `contrast`, `inGamut`, `clampToGamut`.
- Host modules: `NativeModule.new(specifier)` with `.function(...)`, `.hook(...)` (via
  `service NativeCallHook`), `.constant(...)`, and `.describe(...)` for `.d.ts` generation.
- Standalone evaluation: `StandaloneExpression`, `ExpressionEvaluator`, and `evaluate_expression`.
