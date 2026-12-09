# To do

- Test `brew uninstall` (module "Hooks around a Homebrew removal" of SleepSteward
  `docs/test-plans/manual-full.md`), with `sleep-steward`; then update its `docs/updates.md`.
- Tested with 1.1.0 on 2026-12-06 (macOS 27.2.1): `brew upgrade` skips (the cask has
  `auto_updates` and the app is already at that version: expected); `brew reinstall` asks the
  administrator password, suspends the agent hooks and reinstalls; the app puts the hooks back and
  registers the service again by itself.
- This Mac's cask metadata was still at 1.0.0 while the app had been replaced by hand.

- 2026-12-26 or later: the official `homebrew/cask` is not targeted for now: the repository is under 30 days old until
  2026-12-26 and below the notability thresholds (225 stars, or 90 forks/watchers when
  self-submitted; 75/30/30 when submitted by someone else).
