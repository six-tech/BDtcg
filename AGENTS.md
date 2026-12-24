# BDtcg — Agent Rules & Architecture

Full port of `dXn.Dtcg` v1.4.0 to Blood `0.0.19`.

## Mandatory Blood Skill Rule

**ALWAYS load and follow the Blood skill before writing, editing, or debugging ANY `.blood` or `package.blood` file:**
- Load `blood/SKILL.md` (and `bloodport/SKILL.md` when porting Rust code) from your configured skills directory.
- Consult `references/language.md`, `references/errors.md`, and `references/traps.md` for syntax, ownership, and diagnostic questions.
- Use the native `blood` CLI (`blood --version`):
  - `blood guide <topic>` (`std`, `language`, `ownership`, `effects`, `packages`, `ffi`, `traps`)
  - `blood map --sig src/` / `blood show --docs <sym>`
  - Inner loop: `blood --db .blood/worker-<name> test -k '<pat>' <file>` (always use an isolated `--db` per parallel worker; use the default `.blood/store` for final verification)
  - Finish gate: `blood check`, `blood lint` (**0 findings**), and `blood test --release --all-reaching` (**0 failed, 0 skipped, 0 refused**).

## Blood Language Rules (Never Violate)

- **Visibility:** Always write explicit `pub` on exported items/fields and `priv` on internal items/fields. Never leave new definitions bare.
- **No `let mut`:** Write `let i: u64 = 0; i += 1`.
- **No `copy struct`:** Write `@derive(Copy, Eq)` on plain value types (`linear struct` for must-consume handles). Never write `@derive(Clone)`.
- **Explicit `mut` / `move` at call sites:** `f(mut x)`, `f(move x)` (dot-call `mut` receiver is automatic).
- **Trailing effects:** `fn f(x: T) -> U needs { S } fails { E }` — `needs`/`fails` always come after `-> U`.
- **Leading-dot constructors:** `.Some(x)`, `.None`, `.Ok(x)`, `.Err(e)` (never `Option.Some { value: x }`).
- **Comments:** `//` and `///` ONLY (`/* */` is a syntax error).
- **No `as` casts:** Use `.to_f32()`, `.to_f64()`, `.to_u64()`, `.to_i64()`, `.to_u32()`, etc.
- **Zero `unsafe`:** Never write `unsafe` anywhere in `.blood`.
- **No struct operator overloading:** Use `.add()`, `.sub()`, `.mul()`, etc. on value types.
- **No unrefined `type` aliases & no trait associated types:** Use concrete types directly, flat `Vec`/slab containers, or Blood `service` seams.
- **Second-class closures only:** Pass `{ x => ... }` inline as call arguments; never store capturing closures in locals, structs, or enums.
- **No moving out of index places:** Use `std.mem.take`, `std.mem.replace`, `Vec.replace`, or `Vec.take`.
- **Pure library capabilities:** Keep `bdtcg/src/` strictly `caps: []`; confine host effects (`std.sys.SystemFs`, `std.sys.SystemStdio`) to `tests/` under `test_caps: [.Fs, .Env, .Stdio]`.
- **Manifest rule:** Never put `src: "src"` in a `package.blood` that has `tests/` beside `src/`; every `Batch.include` glob must match at least one existing `.blood` file.
- **Omit trailing `;`** unless separating two statements on one line.
- **LF line endings:** Keep `core.autocrlf=false` and `core.eol=lf` (especially for vendored fixtures under `bdtcg/tests/fixtures/dtcg-test-suite/2025.10/`).

## Architecture & Module Map

- `bdtcg/` — Pure DTCG 2025.10 core (`caps: []`, `test_caps: [.Fs, .Env, .Stdio]`).
- `bdtcg_expressions/` — JS/TS token expression runtime depending on `bjs` (`bjs`, `bquickjs`, `boxc` locked via GitHub `.Git` deps in `package.lock`, linking prebuilt native libs via `scripts/fetch-bjs-native.sh` / `scripts/use-bjs-native.ps1` with zero Rust or C compilation).
- `bdtcg_gen/` — Two-stage CLI codegen and validation tool (`caps: [.Fs, .Env, .Process, .Stdio]`).

## Verification Standard

- Upstream reference: `../../dXn/dXn.Dtcg` (`dXn.Dtcg` v1.4.0, read-only).
- Never weaken assertions, widen color tolerances (`1e-12`/`1e-9`/`1e-5`/`1e-3`), add `KNOWN_GAPS`, or skip failing fixtures.

## Releases (BloodyRelease)

`BloodyRelease` is in effect for releases, configured by `bloody-release.toml` (all 3 packages share `version_group = "bdtcg"` and a single `vX.Y.Z` tag owned by `bdtcg`; `BDtcg` has no separate `.github/workflows/release.yml`, so `git_release_enable = true` publishes GitHub Releases directly).

- **Use Conventional Commits** (`feat:`, `fix:`, `perf:`, `feat!:`). **Do not manually bump `package.blood` versions, edit `CHANGELOG.md` release headers, or push `v*.*.*` tags by hand** — let `bloody-release` drive them.
- **Install CLI:** download `bloody-release-{linux-x86_64,macos-arm64,windows-x86_64.exe}` from https://github.com/six-tech/BloodyRelease/releases/latest (or build from `../BloodyRelease` via `blood build --opt 3 pkg/bloody_cli -o target/bloody-release`).
- **Standard commands (run from repo root):**
  - Preview next bump & tags: `bloody-release update --manifest-path workspace.blood --dry-run -o json`
  - Apply version bumps & `CHANGELOG.md`: `bloody-release update --manifest-path workspace.blood`
  - Open/update Release PR: `bloody-release release-pr --manifest-path workspace.blood --git-token "$GIT_TOKEN"`
  - Preview/publish tag & GitHub Release (`verify_check`, `verify_lint`, `verify_test` enabled): `bloody-release release --manifest-path workspace.blood --dry-run` (drop `--dry-run` and pass `--git-token "$GIT_TOKEN"` to tag & publish)
  - Explicit version override across all 3 packages: `bloody-release set-version <version> --manifest-path workspace.blood`
