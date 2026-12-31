cask "exiledanvil" do
  version "0.2.10"
  sha256 "829b4197a811097158712a6afd83eedbe2f5fb79fd1b474bbd03ccf2888e8408"

  url "https://github.com/jercle/exiledanvil-releases/releases/download/v#{version}/ExiledAnvil-#{version}-macos-universal.dmg"
  name "ExiledAnvil"
  desc "Build planner for Path of Exile 1 and 2"
  homepage "https://exiledanvil.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "ExiledAnvil.app"

  # Saved builds and settings (~/Library/Application Support/pob-go) are left.
  zap trash: [
    "~/Library/Caches/com.jercle.pobgo",
    "~/Library/Caches/pob-go",
    "~/Library/Preferences/com.jercle.pobgo.plist",
    "~/Library/Saved Application State/com.jercle.pobgo.savedState",
    "~/Library/WebKit/com.jercle.pobgo",
  ]

  caveats <<~EOS
    ExiledAnvil is not notarized by Apple, so macOS stops it the first time.
    Open it once, close the message, then go to
      System Settings > Privacy & Security
    and press "Open Anyway".
  EOS
end
