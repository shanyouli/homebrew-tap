cask "neriplayer" do
  version "27.1.2092"
  sha256 "e5fd4c43d8ece4a93d6adc27050c73da72e986e41d861605f453a005ddf1a98a"

  url "https://github.com/cwuom/NeriPlayer-Desktop/releases/download/NeriPlayer-#{version}/NeriPlayer_#{version}_aarch64-adhoc.dmg"
  name "NeriPlayer"
  desc "Music player with lyrics and online sources"
  homepage "https://github.com/cwuom/NeriPlayer-Desktop/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "NeriPlayer.app"

  caveats <<~EOS
    NeriPlayer is ad-hoc signed and not notarized. macOS may block it on first
    launch; follow the release instructions to allow it in Privacy & Security.
  EOS
end
