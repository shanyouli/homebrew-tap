cask "myplayergo" do
  arch arm: "arm64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "0ad3eb6a3ad1626e39d5ca4d4491cead1678981ef6dd0a11ce986948b75b5ee8",
         intel: "4a874733ef8c5b16fb6a9030af5fc95bfab07f562ca2bd4448e6a3fb9842caf0"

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
