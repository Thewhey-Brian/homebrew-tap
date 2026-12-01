cask "sayso" do
  version "0.1.0"
  sha256 "f996bdcf00a336bf4af8e3d78290fe11e192541172091bf6b1827f92e42650ab"

  url "https://sayso.rockystonelabs.com/download/Sayso-#{version}.dmg"
  name "Sayso"
  desc "Dictation that types clean text where your cursor is"
  homepage "https://sayso.rockystonelabs.com/"

  livecheck do
    url "https://sayso.rockystonelabs.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Sayso.app"

  uninstall quit: "app.sayso.Sayso"

  # Speech models in ~/Library/Application Support/FluidAudio may be shared with other apps, so they stay.
  zap trash: [
    "~/Library/Application Support/Sayso",
    "~/Library/Caches/app.sayso.Sayso",
    "~/Library/HTTPStorages/app.sayso.Sayso",
    "~/Library/Logs/Sayso",
    "~/Library/Preferences/app.sayso.Sayso.plist",
  ]
end
