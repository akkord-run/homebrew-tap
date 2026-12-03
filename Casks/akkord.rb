cask "akkord" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 "4162c287065099cb8050d2ede74f0c5723783001e35654ae5086c9afdc7f0bac"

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
