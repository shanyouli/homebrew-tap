cask "myplayergo" do
  arch arm: "arm64", intel: "x64"

  version "0.2.5"
  sha256 arm:   "c0b8ef192895ceb77bf17611c93a5b4cf9536bc1171e583addb5ecb7afe6f29e",
         intel: "9089546a2b803c86b01fa6d7c6a55a08c974b7d983d1b2d900050e36b5b68e4f"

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
