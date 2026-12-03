cask "akkord" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 "1763280293a06d67e12c9ee523b6d20544ccac60fb6adf17220bee81ab86e83c"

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
