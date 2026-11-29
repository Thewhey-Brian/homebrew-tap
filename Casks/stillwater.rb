cask "stillwater" do
  version "0.6.22"
  sha256 "dc00d6aa3eb75a23f606fbb94f338bab02144b3e8508df512dd14b8759b93f84"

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
