# Changelog

All notable changes to this crate are documented in this file. The format is
based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this
crate adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

A note on versions: the crate's version is the shim's. A module's identity is
its digest, named by a Rule System event; any change to the module's bytes —
this crate's, the engine's, the session kernel's, a dependency's, the
toolchain's — is a new module, hence a new rule system, whatever the version.

## [0.2.1] — 2026-12-15

The module of **`sashite.sanki.kernel/2`** on `sashite-sanki-engine` 0.13.1.
One answer of the module changes, so its bytes do, and its digest: this
release's module is another module than 0.2.0's, and the one a Rule System
event of `kernel/2` is to name. `src/` is unchanged.

### Fixed

- **`apply` refuses a castling that names a piece** — through the engine,
  0.13.1 (*Kernel — Sanki* §I.4, condition 2: `actor` is `null` on every
  board move that does not promote). The module of 0.2.0 answered
  `["e1","g1","queen"]` with the position of the castling `["e1","g1",null]`:
  a ply `apply` admitted and `legal_moves` did not list. It now answers
  `illegal`. No other answer of the corpus changes: the 554 responses the
  module of 0.2.0 gave are given again, byte for byte.

### Changed

- **Dependencies**: `sashite-sanki-engine` `^0.13.1` (was `^0.13`), so that
  the library, too, is never built on the engine that has the defect; in
  `Cargo.lock`, the dependency graph of the pinned build, that crate alone
  moves (0.13.0 → 0.13.1).
- **The vendored corpus**: `legality.json`, still version 4, carries 374
  vectors (was 372), byte-identical to *Sanki conformance vectors* — the two
  added are that castling, one for each seat. The module of 0.2.0 fails both.

### Build

- **The pinned build pins its platform, `linux/amd64`** (`build/Dockerfile`).
  The image was pinned by the digest of a multi-arch manifest, and the
  machine that compiles enters the bytes. The sources of 0.2.0 give
  `eacf9d7c…94738` on x86_64 — in the container on a CI runner, and outside
  it with the container's layout — and `afc27288…c3a6` in the container on
  an Apple-silicon Mac: two files of 876 336 bytes, the same sections but
  for the order of the functions and of the data, each passing the corpus
  in the two runtimes, the differential and the extreme session. A module
  has one digest: the recipe now says which. On a machine that is not
  x86_64 the build runs under emulation; on an Apple-silicon Mac the Rust
  compiler did not survive QEMU's (Docker Desktop 4.102).
- **The digest is recorded and held**: `build/sanki.wasm.sha256` carries the
  digest of the module the sources give —
  `2c95d1d94a3f1d780cae41e90e7f22e984b42d53298599e66ef38e41ec533db7`
  (876 360 bytes) for this release,
  `eacf9d7cd6f813fd7cd2394708b423d5de71cc5f0ef43a0e9adf3f22ab394738`
  for 0.2.0 — and CI runs the pinned build on every commit and checks it
  (`pinned-build`). A change of the module's bytes, whatever its cause, fails
  that job until the recorded digest is changed with it: a new module is a
  decision, never a side effect.

### Noted

- The module the Rule System event of September 2026 names for `kernel/1`
  (`af46f5a0…33d5b2`, sources `924b532`) is not the output of this recipe: it
  carries the paths of a cargo registry under `/root/.cargo`, which the
  pinned container, whose registry is under `/usr/local/cargo`, remaps to
  `/registry`. Its digest reproduces from `924b532` on x86_64 with the
  registry there, byte for byte; the bytes the event names are the rule
  either way (ADR-0034 §9). That module has the castling defect too — its
  engine is 0.10.2 — and stays what it is: the rule system of `kernel/1`.

### Verification

On the module of the pinned build, `2c95d1d9…33db7`:

- the corpus through the module under `wasmi` and under V8, byte-identical:
  556 responses (legality 374, scenarios 138, selection 17, clock 17,
  time 5, the rule system 4, the extreme session), 0 expectation failures,
  0 differing — and the 554 of them the module of 0.2.0 answers, with the
  same bytes;
- the module of 0.2.0 (`eacf9d7c…94738`) on this corpus, under V8: two
  expectation failures, the two vectors added, and no other;
- the random-session differential against the native crates: 27 games,
  2 153 positions;
- the extreme session (attested) answered within the memory.

## [0.2.0] — 2026-12-14

The module of **`sashite.sanki.kernel/2`** — a new rule system, on
`sashite-sanki-engine` 0.13.0 and `sashite-sanki-session` 0.16.0. The shim computes no rule, and none of its thirteen operations
changes shape: what the module answers is what those two crates now answer.

### Changed

- **`describe.kernel` is `sashite.sanki.kernel/2`** — `KERNEL` is the
  engine's own statement (`rules::KERNEL_ID`), no longer a literal of this
  crate. `describe.parameters`, `describe.variants` and `describe.positions`
  are those of `kernel/2` as the engine reports them: the piece vocabularies
  (the Prisoner listed, derived, in xiongqi's), `face`, `promotion.kind`,
  `capture.turned` and `capture.returned`, the drops of both players between
  ōgi and xiongqi, the nine initial positions.
- **Dependencies**: `sashite-sanki-engine` `^0.13` (was `^0.11.1`) and
  `sashite-sanki-session` `^0.16` (was `^0.15`) — versions the published
  crates of `kernel/1` do not satisfy.
- **`Cargo.lock`, the dependency graph of the pinned build**: the two crates
  come from the registry (0.13.0, 0.16.0); `serde_json` goes from 1.0.151 to
  1.0.157 and `serde`, `serde_core`, `serde_derive` from 1.0.229 to 1.0.230
  — `cargo deny check`, which this repository's CI runs, refused the former
  for three RustSec advisories (RUSTSEC-2026-0649, -0650 and -0659) and
  reported the latter as yanked. All four are in the module. The test
  runtime `wasmi` goes from 2.0.0, yanked, to 2.0.6: a dev-dependency, which
  the module does not contain.
- **The vendored corpus is that of `kernel/2`**: `legality.json` version 4
  (372 vectors) and `scenarios.json` version 11 (57 vectors), byte-identical
  to *Sanki conformance vectors*; `selection.json`, `time.json` and
  `clock.json` are unchanged. `tests/module.rs` and `harness/node/run.mjs`
  check the **`irreversible`** member of `apply`'s response against each
  legality vector's, as the corpus README's §Through the module requires
  since version 4, and `tests/module.rs` the version of the two files.

### Verification

On the module built from this release's sources and lock file
(`cargo build --release --target wasm32-unknown-unknown --locked`). The
digest is not recorded here: it is the one the pinned build (`build/build.sh`)
prints from this release's commit.

- the corpus through the module under `wasmi` and under V8, byte-identical:
  554 responses (legality 372, scenarios 138 — each scenario self-timed and
  attested —, selection 17, clock 17, time 5, the rule system 4, the extreme
  session), 0 expectation failures, 0 differing;
- the random-session differential against the native crates: 27 games,
  2 153 positions, on the armies of `kernel/2`;
- the extreme session (attested) answered within the memory.

## [0.1.0] — 2026-09-05

The first module under `sashite.sanki.kernel-abi/1`
([ADR-0034](https://github.com/sashite/web-specs.md/blob/main/adr/adr-0034-reference-build.md);
[Kernel ABI — Sanki](https://github.com/sashite/web-specs.md/blob/main/nostr/support/kernel-abi-sanki.md)).

### Added

- **The module.** `memory` (`min = max = 2048` pages), `abi`, `alloc` and
  `call`; an empty import section, no start section; the ABI's core profile
  and nothing else (validated by the harness with exactly that feature set).
  The arena protocol: `alloc` frees the previous request and response buffers
  and reserves the request's, `call` answers and keeps the response until the
  next `alloc`; a length above the bound is refused by `alloc` (`0`) and, when
  `alloc` is bypassed, by `call` (`oversized`) before any memory is read. The
  allocator is `talc` over a 120 MiB arena claimed inside the fixed memory.
- **The thirteen operations** over `sashite-sanki-engine` 0.11.1 and
  `sashite-sanki-session` 0.15.0: `describe` (with `max_step = 300`, the
  parameters in the kernel specification's shape, the nine initial positions),
  `ggn` (the variant's table generated from the module's own geometry, in
  canonical form), `legal_moves`, `apply` (the irreversible bit from
  `engine::apply_ply`), `classify`, `natural_state`, `verdict_at`, `check`,
  `select_conclusion`, and the test-only `select`, `elapsed`, `charges`,
  `clock`.
- **Strictness** (§JSON): a lexical scan before any typed parse refuses a
  duplicate member, nesting beyond eight levels, a fraction, an exponent, a
  leading zero, `-0`, an invalid or unpaired escape, a control character in a
  string, a BOM, trailing bytes; the typed parse refuses unknown and missing
  members and out-of-range values (timings and durations in `[0, 2^40)`,
  counts in `[0, 2^31)`, lowercase 64-hex ids); equal seats and an invalid
  time control are `malformed`, a position with `second` to move
  `invalid_position`. A Ply beyond `max_step`, from another session or from a
  non-player is ignored; a Conclusion's claim is admitted in kind `3425`'s
  domain and judged by the module (`wrong`, never `malformed`).
- **Canonical responses**: sorted members, no whitespace, minimal escaping —
  `serde_json`'s output over ordered maps, byte-identical across runtimes.
- **Verification** as the ABI's §Conformance of a build requires: the corpus
  (v10, every category but `puzzle`) through the module under `wasmi` and
  under V8 with byte-identical responses (247 responses, the extreme session
  included), scenarios both self-timed and attested; a random-session
  differential against the native engine (27 games, 2 083 positions); the
  extreme session (27.8 MiB, attested) completing within the memory; the
  ABI's errors and claim domain natively.
- **The pinned build** (`build/`): `rust:1.96.0-slim-bookworm` by digest, the
  toolchain of `rust-toolchain.toml`, `Cargo.lock`, `wasm32-unknown-unknown`,
  release with `panic = "abort"`, no debug information, paths remapped; the
  digest printed.
