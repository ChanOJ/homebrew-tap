# homebrew-tap: project notes

Public personal Homebrew tap `ChanOJ/homebrew-tap` (created 2026-12-01), local copy
`~/Code/homebrew-tap`. Cask `sleep-steward` (Sleep Steward, `ChanOJ/SleepSteward`; the Lite
edition is not distributed here). Install command and uninstall steps: `README.md`. Also read the
global instructions first.

## Map

- `Casks/sleep-steward.rb`: the cask. The `clamstop` cask (ClamStop 1.x) was removed on 2026-12-13
  without a `tap_migrations.json` entry (separate apps, no migration; never run both). Description and README
  follow `docs/brand.md` of the SleepSteward repository (change that first). `brew style` refuses "Mac" in a cask `desc` ("MacBook" passes).
- `scripts/bump.sh [version]`: points the cask at a Sleep Steward release (latest final by default):
  checks the published SHA-256, then edits version and checksum.
- `.github/workflows/ci.yml`: "Style and audit" (`brew style chanoj/tap`, macOS runner).

## Rules

- Pull requests only. This repository has no GitHub auto-merge: merge once "Style and audit" is
  green (on "Pousse et merge", merge it after CI, do not wait on a watcher).
- Never add a destructive step to the cask's `uninstall` stanza: it also runs on `brew upgrade`.
  What the app and `--suspend-agent-hooks` do around a removal: SleepSteward `docs/updates.md`
  ("Homebrew").
- After each final Sleep Steward release: from an up-to-date `main`, new branch, `scripts/bump.sh`,
  commit `Casks/sleep-steward.rb`, pull request. Until then `brew install` gets the previous version,
  which updates itself with Sparkle.
- Before installing a Sleep Steward build on the author's Mac, read SleepSteward `AGENTS.md`
  ("Installing a new build"): Homebrew shares the app in `/Applications`.

State of the tap: see `TODO.md`.
