# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0](https://github.com/six-tech/BDtcg/releases/tag/v0.1.0) - 2026-12-23

### Added

- *(bdtcg)* port catalog, flatten, resolver, runtime, and 250/250 corpus
- *(bdtcg)* port foundation, json_ext, values, 14-space color math, and fixture harness
- *(bdtcg)* scaffold workspace, manifests, LF fixtures, and sha256 vector tests
- *(bdtcg_expressions)* port expression runtime, 159 tests, and CI
- *(bdtcg_gen)* add 2-stage codegen CLI and 27 compile-fail rules

### Fixed

- *(bdtcg)* close core DTCG parity gaps and restore full test parity
- *(bdtcg_expressions)* close full expression runtime, rounding, wrapper, and parity gaps
- *(bdtcg_gen)* full recursive codegen, scanner hardening, and real-bdtcg e2e tests
- *(bdtcg_gen)* align emit_module with NativeModule fn-pointer API
