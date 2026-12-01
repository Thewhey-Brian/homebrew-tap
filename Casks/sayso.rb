cask "sayso" do
  version "0.1.3"
  sha256 "8f064adb81d2f29434938cc63e02bca57fdacc901b9092bd6012e884a3813f2d"

  url "https://sayso.rockystonelabs.com/download/Sayso-#{version}.dmg"
  name "Sayso"
  desc "Dictation that types clean text where your cursor is"
  homepage "https://sayso.rockystonelabs.com/"

  livecheck do
    url "https://sayso.rockystonelabs.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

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
