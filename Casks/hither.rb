cask "hither" do
  version "0.3.0"
  sha256 "566cfdb3711cd244149900347810d0b10dfacfbd49520b72264c0ea56d98c548"

  url "https://github.com/erenbekman/hither/releases/download/v#{version}/Hither_#{version}_universal.dmg"
  name "Hither"
  desc "Pull requests, checks and deploys in the menu bar"
  homepage "https://erenbekman.github.io/hither/"

  depends_on macos: ">= :ventura"
  auto_updates true

  app "Hither.app"

  uninstall quit: "dev.hither.app"

  zap trash: [
    "~/Library/Application Support/dev.hither.app",
    "~/Library/Caches/dev.hither.app",
    "~/Library/WebKit/dev.hither.app",
  ]

  caveats <<~EOS
    If you installed hooks for Claude Code, Codex, Copilot CLI or opencode,
    remove them first from Hither → Settings → Connections → Remove.
    Tokens stay in your login Keychain under the service "dev.hither.app".
  EOS
end
