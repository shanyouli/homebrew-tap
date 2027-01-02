cask "giligili" do
  version "0.2.0"
  sha256 "72ff0decd48bd8680f65dd962b2f2ef406d9c8e0258c6b403b80e15fb35ec5d3"

  url "https://github.com/mengdehong/GiliGili/releases/download/v#{version}/giligili-macos-arm64.dmg"
  name "GiliGili"
  desc "Bilibili client with video playback and danmaku"
  homepage "https://github.com/mengdehong/GiliGili/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "GiliGili.app"

  zap trash: "~/Library/Preferences/io.github.wenmou.giligili.plist"

  caveats <<~EOS
    Apple notarization could not be confirmed. If Gatekeeper blocks the app, Control-click it and choose Open.
  EOS
end
