cask "lokyr" do
  version "1.10.1"
  sha256 "21f35bc87eab2a30d85972fe417e6587efa2f9f623d92215bbd4363826641f56"

  url "https://github.com/sephiroth74/lokyr/releases/download/v#{version}/Lokyr-#{version}.dmg"
  name "Lokyr"
  desc "Terminal emulator whose every feature is a plugin"
  homepage "https://lokyr.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Lokyr.app"
  binary "#{appdir}/Lokyr.app/Contents/MacOS/lokyr"
  binary "#{appdir}/Lokyr.app/Contents/MacOS/sleip"

  zap trash: [
    "~/.config/lokyr",
    "~/Library/Application Support/lokyr",
    "~/Library/Caches/io.github.sephiroth74.lokyr",
    "~/Library/Caches/lokyr",
    "~/Library/HTTPStorages/io.github.sephiroth74.lokyr",
    "~/Library/Logs/Lokyr",
    "~/Library/Preferences/io.github.sephiroth74.lokyr.plist",
    "~/Library/Saved Application State/io.github.sephiroth74.lokyr.savedState",
  ]
end
