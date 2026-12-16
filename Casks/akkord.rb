cask "akkord" do
  arch arm: "-arm64", intel: ""

  version "1.0.1"
  sha256 arm:   "46fc62764cb04ca6f6911b20732a04bc09006e5c0efac80ad387b9af6a920a12",
         intel: "67e1cd29558f2c63ebefb1265f747da73b59a259eecac209012b4f0fc0fd6428"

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
