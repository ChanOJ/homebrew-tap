# ChanOJ's Homebrew tap

## ClamStop

[ClamStop](https://github.com/ChanOJ/SleepSteward) is a free, open source Mac menu bar app: your
MacBook stays awake while work runs, can sleep when you close the lid, and hibernate to spare the
battery (macOS 14 Sonoma or later). This cask installs the full edition; ClamStop Lite is not
distributed here.

```bash
brew install --cask chanoj/tap/clamstop
```

Updates come from the app itself (menu > Check for Updates…) or from `brew upgrade`.

### Uninstall

1. In ClamStop Settings > App, click **Uninstall ClamStop…**: it restores the default sleep
   settings and removes its hooks from your AI agents' settings, its background service and its
   login item.
2. Remove the app and what is left (`--zap` also deletes preferences and caches):

   ```bash
   brew uninstall --zap --cask clamstop
   ```

Running step 2 alone stops the background service, which restores the sleep settings it changed
(administrator password asked), and, with ClamStop later than 1.0.0, removes the AI agent hooks
(they come back if you install ClamStop again without `--zap`). With 1.0.0, or if the app was
deleted first, the hooks stay: see
[If the app was deleted first](https://github.com/ChanOJ/SleepSteward/blob/main/docs/user-guide.md#if-the-app-was-deleted-first).

## After each ClamStop release

Run from an up-to-date `main`, once the release is published:

```bash
git switch -c clamstop-update
```

```bash
scripts/bump.sh
```

Commit `Casks/clamstop.rb`, open a pull request, and merge it when the CI check passes.
`scripts/bump.sh 1.0.1` targets a given version. Until then, `brew install` gets the previous
version, which updates itself with Sparkle.
