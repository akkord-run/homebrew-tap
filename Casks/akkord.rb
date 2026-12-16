cask "akkord" do
  arch arm: "-arm64", intel: ""

  version "1.0.2"
  sha256 arm:   "e36ffd4582a9be8629dbdcc98595d0f37cb3285095ab06f06354435b06bd6dc3",
         intel: "cda60a03a7a47b840d573c60dbc006bc4b5e97b1464690d13b13f70575ae7230"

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
