# BDtcg

Port of `dXn.Dtcg` v1.4.0 (W3C DTCG 2025.10 design-token runtime, expression evaluator, and codegen CLI) to Blood `0.0.19`.

## Packages

- `bdtcg` — Pure DTCG 2025.10 parser, color math, value validation, and resolver (`caps: []`).
- `bdtcg_expressions` — JavaScript/TypeScript token expression runtime built against `BJs` `bjs.JsEngine` and `bjs.TsCompiler`.
- `bdtcg_gen` — Two-stage Blood codegen and validation CLI driven by `blood --json map --sig --docs --all`.
