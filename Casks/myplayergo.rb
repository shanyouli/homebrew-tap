cask "myplayergo" do
  arch arm: "arm64", intel: "x64"

  version "0.2.6"
  sha256 arm:   "a258df5b0d2522e1eb9df7ff4431d150deeebd95e5241350b596b9207b9e5610",
         intel: "2aece85697f125d809b99f9a99d88c8f5f62c8c54d9a2763491cd5910263f739"

  url "https://github.com/WhiteBr1ck/MyPlayerGO/releases/download/v#{version}/MyPlayerGO-#{version}-macos-#{arch}.dmg"
  name "MyPlayerGO"
  desc "Desktop video player and poster-wall media library"
  homepage "https://myplayergo.whitebr1ck.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MyPlayerGO.app"

  caveats <<~EOS
    The app is not code-signed. If Gatekeeper blocks the first launch, Control-click the app and choose Open.
  EOS
end
