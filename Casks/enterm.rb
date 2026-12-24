cask "enterm" do
  version "0.1.11"
  sha256 "d131468f081433e4ca07d45dcb14681a866a48cc71cc6a2eb8d1b0e267a7ae51"

  url "https://github.com/enmerasoftware/enterm/releases/download/v#{version}/Enterm-#{version}.dmg"
  name "Enterm"
  desc "Canvas for AI coding agents that keeps the official programs unchanged"
  homepage "https://github.com/enmerasoftware/enterm"

  livecheck do
    url "https://github.com/enmerasoftware/enterm/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  # Sparkle updates the app itself.
  auto_updates true
  depends_on macos: :sonoma

  app "Enterm.app"

  zap trash: [
    "~/Library/Application Support/Enterm",
    "~/Library/Caches/tr.com.enmera.enterm",
    "~/Library/HTTPStorages/tr.com.enmera.enterm",
    "~/Library/Preferences/tr.com.enmera.enterm.plist",
    "~/Library/Saved Application State/tr.com.enmera.enterm.savedState",
  ]
end
