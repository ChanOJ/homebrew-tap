cask "sleep-steward" do
  version "2.0.0"
  sha256 "80aa9ab873b0ea540038130571447da23a1c51b34258b745908253e935ea0b4d"

  url "https://github.com/ChanOJ/SleepSteward/releases/download/v#{version}/SleepSteward-#{version}.dmg"
  name "Sleep Steward"
  desc "Keep a MacBook awake while work runs, and put it to sleep afterwards"
  homepage "https://chanoj.github.io/SleepSteward/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "SleepSteward.app"

  # Also runs on `brew upgrade` and `brew reinstall`: nothing here may delete settings.
  # Stopping the daemon (SIGTERM) makes it restore `hibernatemode`, cancel its scheduled
  # wakes and release `disablesleep` if Sleep Steward set it.
  # The script takes Sleep Steward's hooks out of the AI agents' settings; the app puts them back
  # at its next launch, so an upgrade keeps them. It succeeds when the app is already gone.
  uninstall launchctl: "io.github.chanoj.sleepsteward.daemon",
            quit:      "io.github.chanoj.sleepsteward",
            script:    {
              executable:   "/bin/sh",
              args:         [
                "-c",
                '[ ! -x "$1" ] || "$1" --suspend-agent-hooks',
                "sh",
                "#{appdir}/SleepSteward.app/Contents/MacOS/SleepSteward",
              ],
              must_succeed: false,
            }

  zap delete: "/Library/Application Support/SleepSteward",
      trash:  [
        "~/.claude/settings.json.sleepsteward-backup",
        "~/.codex/hooks.json.sleepsteward-backup",
        "~/.copilot/hooks/sleepsteward.json",
        "~/.copilot/hooks/sleepsteward.json.sleepsteward-backup",
        "~/.cursor/hooks.json.sleepsteward-backup",
        "~/.gemini/config/hooks.json.sleepsteward-backup",
        "~/.gemini/settings.json.sleepsteward-backup",
        "~/.kiro/hooks/sleepsteward.json",
        "~/.kiro/hooks/sleepsteward.json.sleepsteward-backup",
        "~/.vibe/hooks.toml.sleepsteward-backup",
        "~/Library/Caches/io.github.chanoj.sleepsteward",
        "~/Library/HTTPStorages/io.github.chanoj.sleepsteward",
        "~/Library/HTTPStorages/io.github.chanoj.sleepsteward.binarycookies",
        "~/Library/Preferences/io.github.chanoj.sleepsteward.plist",
        "~/Library/WebKit/io.github.chanoj.sleepsteward",
      ]

  caveats <<~EOS
    Before uninstalling, use Sleep Steward Settings > App > "Uninstall…": it also removes the
    login item.
  EOS
end
