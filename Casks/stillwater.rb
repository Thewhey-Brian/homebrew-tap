cask "stillwater" do
  version "0.6.25"
  sha256 "0933b10da9f17e50e8881a7f57e9507f9d79439b99b3a9ba440d5fdac54f54ec"

  url "https://stillwater.rockystonelabs.com/download/Stillwater-#{version}.dmg"
  name "Stillwater"
  desc "Menu bar monitor for Macs running coding agents"
  homepage "https://stillwater.rockystonelabs.com/"

  livecheck do
    url "https://stillwater.rockystonelabs.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Stillwater.app"
  binary "#{appdir}/Stillwater.app/Contents/Helpers/stillwater"

  uninstall quit: "app.stillwater.Stillwater"

  zap trash: [
    "~/Library/Application Support/Pulse",
    "~/Library/Application Support/Stillwater",
    "~/Library/Caches/app.stillwater.Stillwater",
    "~/Library/HTTPStorages/app.stillwater.Stillwater",
    "~/Library/Preferences/app.stillwater.Stillwater.plist",
  ]
end
