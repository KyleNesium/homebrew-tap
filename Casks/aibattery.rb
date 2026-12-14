cask "aibattery" do
  version "3.6.1"
  sha256 "aefdbc70679b8ec3f6342e30a34500d67c4477de9486763c2001856b7d09f7f0"

  url "https://github.com/KyleNesium/AIBattery/releases/download/v#{version}/AIBattery.zip"
  name "AI Battery"
  desc "Claude Code and Codex rate limits, context health and token usage"
  homepage "https://aibattery.dev/"

  depends_on macos: :ventura

  app "AIBattery.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-cr", "{{appdir}}/AIBattery.app"],
        writable_paths: ["AIBattery.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Application Support/AIBattery",
    "~/Library/Preferences/com.KyleNesium.AIBattery.plist",
  ]

  caveats <<~EOS
    AI Battery shows Claude Code and Codex usage; it needs Claude Code and/or the Codex CLI.

    On first launch:
    1. Click "Always Allow" when prompted for Keychain access
    2. Click the star in the menu bar and sign in
    If macOS blocks the app: System Settings → Privacy & Security → Open Anyway
  EOS
end
