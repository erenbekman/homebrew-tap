cask "hither" do
  version "0.2.0"
  sha256 "266e58c62087422d35cd219d65ff5654e587b7b8528a34a4ba04f10576cd3746"

  url "https://github.com/erenbekman/hither/releases/download/v#{version}/Hither_#{version}_universal.dmg"
  name "Hither"
  desc "PRs, deploys and agents in the menu bar"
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
