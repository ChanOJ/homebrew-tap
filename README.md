# ChanOJ's Homebrew tap

## Sleep Steward

[Sleep Steward](https://github.com/ChanOJ/SleepSteward) is a free, open source Mac menu bar app:
your MacBook stays awake while work runs, can sleep when you close the lid, and hibernate to spare
the battery (macOS 14 Sonoma or later).

Homebrew loads a cask from another tap than its own only once you trust it:

```bash
brew trust --cask chanoj/tap/sleep-steward
```

```bash
brew install --cask chanoj/tap/sleep-steward
```

Updates come from the app itself (menu > Check for Updates…) or from `brew upgrade`.

The former cask `clamstop` (ClamStop 1.x) was removed: Sleep Steward is a separate app that does
not take over ClamStop's settings, and the two must not run on the same Mac. If ClamStop is still
installed, click **Uninstall ClamStop…** in its Settings > App before installing Sleep Steward.

### Uninstall

1. In Sleep Steward Settings > App, click **Uninstall…**: it restores the default sleep settings
   and removes its hooks from your AI agents' settings, its background service and its login item.
2. Remove the app and what is left (`--zap` also deletes preferences and caches):

   ```bash
   brew uninstall --zap --cask sleep-steward
   ```

Running step 2 alone stops the background service, which restores the sleep settings it changed
(administrator password asked), and removes the AI agent hooks (they come back if you install
Sleep Steward again without `--zap`). If the app was deleted first, the hooks stay: see
[If the app was deleted first](https://github.com/ChanOJ/SleepSteward/blob/main/docs/user-guide.md#if-the-app-was-deleted-first).

## After each Sleep Steward release

Run from an up-to-date `main`, once the release is published:

```bash
git switch -c sleep-steward-update
```

```bash
scripts/bump.sh
```

Commit `Casks/sleep-steward.rb`, open a pull request, and merge it when the CI check passes.
`scripts/bump.sh 2.0.1` targets a given version. Until then, `brew install` gets the previous
version, which updates itself with Sparkle.
