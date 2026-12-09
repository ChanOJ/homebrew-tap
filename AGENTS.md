# homebrew-tap: project notes

Public personal Homebrew tap `ChanOJ/homebrew-tap` (created 2026-12-01), local copy
`~/Code/homebrew-tap`. One cask, `clamstop` (full edition of ClamStop, `ChanOJ/SleepSteward`; the Lite
edition is not distributed here). Install command and uninstall steps: `README.md`. Also read the
global instructions first.

## Map

- `Casks/clamstop.rb`: the cask. Description and README follow `docs/brand.md` of the ClamStop
  repository (change that first). `brew style` refuses "Mac" in a cask `desc` ("MacBook" passes).
- `scripts/bump.sh [version]`: points the cask at a ClamStop release (latest final by default):
  checks the published SHA-256, then edits version and checksum.
- `.github/workflows/ci.yml`: "Style and audit" (`brew style chanoj/tap`, macOS runner).

## Rules

- Pull requests only. This repository has no GitHub auto-merge: merge once "Style and audit" is
  green (on "Pousse et merge", merge it after CI, do not wait on a watcher).
- Never add a destructive step to the cask's `uninstall` stanza: it also runs on `brew upgrade`.
  What the app and `--suspend-agent-hooks` do around a removal: ClamStop `docs/updates.md`
  ("Homebrew").
- After each final ClamStop release: from an up-to-date `main`, new branch, `scripts/bump.sh`,
  commit `Casks/clamstop.rb`, pull request. Until then `brew install` gets the previous version,
  which updates itself with Sparkle.
- Before installing a ClamStop build on the author's Mac, read ClamStop `AGENTS.md`
  ("Installing a new build"): Homebrew shares the app in `/Applications`.

State of the tap: see `TODO.md`.
