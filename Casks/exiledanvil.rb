cask "exiledanvil" do
  version "0.2.9"
  sha256 "ec935307c2acd8312d840c1efcab832e0e567b56b4411fb2190d42f9ca9737b1"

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
