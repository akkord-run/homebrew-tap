# Homebrew Cask template for Akkord Desktop (`brew install --cask akkord-run/tap/akkord`).
# Release automation populates `sha256` from the signed & Apple-notarized DMG artifact
# published to `akkord-run/akkord-releases` and syncs this cask to `akkord-run/homebrew-tap` (`Casks/akkord.rb`).
cask "akkord" do
  version "1.1.1"
  sha256 "7a5169901818ef379df02572a9ba11d2d53efea1c4322b102d264ff3e07643ba"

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
