cask "akkord" do
  arch arm: "-arm64", intel: ""

  version "1.0.0"
  sha256 arm:   "8c416722bfba7b2ac4aa0671152f210991893e9e3dc9473e6c7ad44e4fd7eea6",
         intel: "3403e4e1dd09b58692744a35435ec910c29f82426403fe70d052bb4b0b4596f6"

  url "https://github.com/akkord-run/akkord-releases/releases/download/v#{version}/Akkord-#{version}#{arch}.dmg"
  name "Akkord"
  desc "Local-first multi-agent orchestration workspace, MCP server, and mobile bridge"
  homepage "https://akkord.run"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Akkord.app"

  zap trash: [
    "~/Library/Application Support/Akkord",
    "~/Library/Logs/Akkord",
    "~/Library/Preferences/ai.akkord.desktop.plist",
    "~/Library/Saved Application State/ai.akkord.desktop.savedState",
  ]
end
