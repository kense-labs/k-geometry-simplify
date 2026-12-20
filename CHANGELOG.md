# Changelog

All notable changes to `k-geometry-simplify` follow [SemVer 2.0.0](https://semver.org/) and the K ecosystem versioning policy.

## [0.1.1] - 2026-12-20

### Fixed
- Scoped internal module namespace to `geometry_simplify_core` (`internal/geometry_simplify_core.k`) to guarantee collision-free multi-package imports across the 2,020-library K ecosystem.
- Re-verified `k task ci`, dual-bound TLC 1.7.4, source mutation witness, and consumer SemVer `^0.1.0` resolution.

## [0.1.0] - 2026-12-20

### Added
- Pure-K implementation of `geometry_simplify` (网格简化) on K `>=0.8.5`.
- Clean modular layout (`geometry_simplify.k` facade + `internal/` core).
- End-to-end test (`tests/e2e.k`), finite-domain oracle (`verification/model.k`), dual-bound TLC 1.7.4 verification, and mutation counterexample.
- Declarative `k.kcl` + `k.lock` package manifest with `tasks` and SemVer tag `v0.1.0`.
