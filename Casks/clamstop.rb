cask "clamstop" do
  version "1.0.0"
  sha256 "5789e7f5827d59e21ac6b2d4bd75c16697c56e8a8726d9f0eab4ef1d8dbf4ce1"

  url "https://github.com/ChanOJ/ClamStop/releases/download/v#{version}/ClamStop-#{version}.dmg"
  name "ClamStop"
  desc "Keep a MacBook awake while work runs, and put it to sleep afterwards"
  homepage "https://chanoj.github.io/ClamStop/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "ClamStop.app"

  # Also runs on `brew upgrade` and `brew reinstall`: nothing here may delete settings.
  # Stopping the daemon (SIGTERM) makes it restore `hibernatemode`, cancel its scheduled
  # wakes and release `disablesleep` if ClamStop set it.
  # The script takes ClamStop's hooks out of the AI agents' settings; the app puts them back at
  # its next launch, so an upgrade keeps them. ClamStop 1.0.0 has no such option and would open
  # instead: the script runs it only when the installed executable knows it. It succeeds when the
  # app is already gone.
  uninstall launchctl: "io.github.chanoj.clamstop.daemon",
            quit:      "io.github.chanoj.clamstop",
            script:    {
              executable:   "/bin/sh",
              args:         [
                "-c",
                '! /usr/bin/grep -qF -e --suspend-agent-hooks "$1" 2>/dev/null || "$1" --suspend-agent-hooks',
                "sh",
                "#{appdir}/ClamStop.app/Contents/MacOS/ClamStop",
              ],
              must_succeed: false,
            }

  zap delete: "/Library/Application Support/ClamStop",
      trash:  [
        "~/.claude/settings.json.clamstop-backup",
        "~/.codex/hooks.json.clamstop-backup",
        "~/.copilot/hooks/clamstop.json",
        "~/.copilot/hooks/clamstop.json.clamstop-backup",
        "~/.cursor/hooks.json.clamstop-backup",
        "~/.gemini/config/hooks.json.clamstop-backup",
        "~/.gemini/settings.json.clamstop-backup",
        "~/.kiro/hooks/clamstop.json",
        "~/.kiro/hooks/clamstop.json.clamstop-backup",
        "~/.vibe/hooks.toml.clamstop-backup",
        "~/Library/Caches/io.github.chanoj.clamstop",
        "~/Library/HTTPStorages/io.github.chanoj.clamstop",
        "~/Library/HTTPStorages/io.github.chanoj.clamstop.binarycookies",
        "~/Library/Preferences/io.github.chanoj.clamstop.plist",
        "~/Library/WebKit/io.github.chanoj.clamstop",
      ]

  caveats <<~EOS
    Before uninstalling, use ClamStop Settings > App > "Uninstall ClamStop…": it also removes
    the login item and, for ClamStop 1.0.0, it is the only way to remove the hooks from your AI
    agents' settings.
  EOS
end
