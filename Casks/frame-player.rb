cask "frame-player" do
  version "2.0.0-beta.128"
  sha256 "5b3e8c7b2d0443ad3c68ce20e6831eafa15ae3e82dbdd41dded38b7f2a155e72"

  url "https://github.com/frameplayer/frame-player/releases/download/v#{version}/Frame.Player.2-#{version}.dmg"
  name "Frame Player 2"
  desc "Frame-accurate video player with looping and HDR features"
  homepage "https://github.com/frameplayer/frame-player/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Frame Player 2.app"

  zap trash: [
    "~/Library/Application Support/app.frameplayer2",
    "~/Library/Caches/app.frameplayer2",
    "~/Library/Preferences/app.frameplayer2.plist",
  ]
end
