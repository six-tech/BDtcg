---
title: Value types
description: All 13 core DTCG 2025.10 types, opt-in ValueExtensions, TypedValue models, and 14-space CSS Color 4 math.
group: Format
order: 40
---

Validation is strict DTCG 2025.10 by default and runs after aliases resolve.

## Core types and opt-in extensions

`TokenType` is a closed 16-variant enum covering:

- **13 core DTCG 2025.10 types:** `color`, `dimension`, `fontFamily`, `fontWeight`, `duration`,
  `cubicBezier`, `number`, `strokeStyle`, `border`, `transition`, `shadow`, `gradient`,
  `typography`.
- **3 opt-in extension types (`ValueExtensions`):** `dxn.dtcg.blur` (`Blur`), `dxn.dtcg.string`
  (`str`), and `dxn.dtcg.boolean` (`bool`), plus typography `lineHeight` given as a `Dimension`.

Enable extensions explicitly when constructing the runtime:

```blood
let options = bdtcg.RuntimeOptions.default().with_extensions(bdtcg.ValueExtensions.all())
let runtime = bdtcg.DtcgRuntime.from_json_with_options("tokens.json", json, options)?
```

## Typed models

Call `ResolvedToken.typed(extensions)` to validate and convert into `TypedValue`:

```blood
let .Some(tok) = tokens.get_view("gutter") else { return () }
let .Dimension { value: gutter } = tok.typed(runtime.options().extensions)? else {
    return ()
}
assert gutter.to_px(16.0) == 24.0
```

All 12 model types plus `Blur` implement `to_json`, `from_json`, and `FromDtcgValue`. Integral
`f64` values within `±2^53` serialize as integers (`-0.0` normalizes to `0`).

## 14-space CSS Color 4 math

`bdtcg/src/color.blood` uses `std.f64` directly across all 14 `ColorSpace` variants (`srgb`,
`srgb-linear`, `hsl`, `hwb`, `lab`, `lch`, `oklab`, `oklch`, `display-p3`, `a98-rgb`,
`prophoto-rgb`, `rec2020`, `xyz-d65`, `xyz-d50` — matching `ColorSpace.ALL_COLOR_SPACES`):

- `Color.convert`, `Color.mix`, `Color.mix_in`
- `Color.lighten`, `Color.darken`, `Color.with_alpha`
- `Color.to_hex`, `Color.from_hex`
- `Color.luminance`, `Color.contrast`, `Color.in_gamut`, `Color.clamp_to_gamut`

All color tests keep upstream's exact tolerances: `1e-12` (sRGB/exact/WCAG self), `1e-9`
(round-trips/contrast/hue), `1e-5` (CSS Color 4/mix), and `1e-3` (lighten/darken).
