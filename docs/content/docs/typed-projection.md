---
title: Typed projection
description: Project resolved tokens into Blood structs with DtcgTokens, DtcgComponentTokens, FromDtcgValue, and TypeRegistry.
group: Integration
order: 70
---

Instead of reading dynamic JSON fields everywhere, implement `bdtcg.DtcgTokens` (and optionally
`bdtcg.DtcgComponentTokens`) directly, or generate them with [`bdtcg_gen`](./codegen.md).

## Core traits

- `FromDtcgValue`: converts a single `ResolvedToken` into a Blood type (`str`, `f64`, `f32`, `bool`,
  all 12 typed models, `Blur`, `LineHeight`, and `TypedValue` implement it out of the box).
- `TypeRegistry`: converts tokens through `convert<T: FromDtcgValue>`.
- `DtcgTokens`: defines `project_at` / `project` to pull a struct's fields from `ResolvedTokens`.
- `DtcgComponentTokens`: adds `component_id() -> str`. Because Blood `0.0.19` does not have
  supertrait syntax, combine both with `<T: bdtcg.DtcgTokens + bdtcg.DtcgComponentTokens>`.

```blood
provide { bdtcg.ExprHook.Disabled } {
    let .Ready(button) = runtime.project<ButtonTokens>([])? else {
        return ()
    }
}
```

## Optional and unmentioned tokens

Projection reads only the paths named by your struct. Unmentioned tokens still resolve and can be
alias targets. `Option<T>` fields decode to `.None` when absent.
