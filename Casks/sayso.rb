cask "sayso" do
  version "0.1.1"
  sha256 "7e95b20a44709155d73bb6b4a73ce590ac718609db1d8fc878ca0cda5a135d7f"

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
