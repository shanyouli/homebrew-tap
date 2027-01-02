cask "neriplayer" do
  version "27.1.2092"
  sha256 "e5fd4c43d8ece4a93d6adc27050c73da72e986e41d861605f453a005ddf1a98a"

  url "https://github.com/cwuom/NeriPlayer-Desktop/releases/download/NeriPlayer-#{version}/NeriPlayer_#{version}_aarch64-adhoc.dmg"
  name "NeriPlayer"
  desc "Music player with lyrics and online music sources"
  homepage "https://github.com/cwuom/NeriPlayer-Desktop/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "NeriPlayer.app"

  zap trash: [
    "~/Library/Application Support/moe.ouom.neriplayer.desktop",
    "~/Library/Caches/moe.ouom.neriplayer.desktop",
    "~/Library/Preferences/moe.ouom.neriplayer.desktop.plist",
    "~/Library/WebKit/moe.ouom.neriplayer.desktop",
  ]
end
