cask "akkord" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 "286595b97553a2eedb682ca5ebd84522beb92941533c292b7e34d3bf277d0c55"

  url "https://github.com/akkord-run/akkord-releases/releases/download/v#{version}/Akkord-#{version}-#{arch}.dmg",
      verified: "github.com/akkord-run/akkord-releases/"
  name "Akkord"
  desc "Local-first multi-agent supervision control plane for coding agents"
  homepage "https://akkord.run/"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Akkord.app"

  zap trash: [
    "~/Library/Application Support/Akkord",
    "~/Library/Preferences/ai.akkord.desktop.plist",
    "~/Library/Saved Application State/ai.akkord.desktop.savedState",
  ]
end
