cask "stillwater" do
  version "0.6.26"
  sha256 "a2cc8c87e3807879491512f9248692d127b7ab183e02e64897eecb6d6aa0e322"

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
