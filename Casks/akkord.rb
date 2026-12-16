# Homebrew Cask template for Akkord Desktop (`brew install --cask akkord-run/tap/akkord`).
# Release automation populates `sha256` from the signed & Apple-notarized DMG artifact
# published to `akkord-run/akkord-releases` and syncs this cask to `akkord-run/homebrew-tap` (`Casks/akkord.rb`).
cask "akkord" do
  version "1.0.0"
  sha256 "8c416722bfba7b2ac4aa0671152f210991893e9e3dc9473e6c7ad44e4fd7eea6"

  url "https://github.com/akkord-run/akkord-releases/releases/download/v#{version}/Akkord-#{version}-arm64.dmg",
      verified: "github.com/akkord-run/akkord-releases/"
  name "Akkord"
  desc "Local-first multi-agent orchestration workspace, MCP server, and mobile bridge"
  homepage "https://akkord.run"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Akkord.app"

  zap trash: [
    "~/Library/Application Support/Akkord",
    "~/Library/Logs/Akkord",
    "~/Library/Preferences/ai.akkord.desktop.plist",
    "~/Library/Saved Application State/ai.akkord.desktop.savedState",
  ]
end
