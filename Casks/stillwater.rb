cask "stillwater" do
  version "0.6.24"
  sha256 "8069ef2866f6571c1382f07e50a24fe152f03f17edac3bc97e82f927a2bfa3ba"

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
