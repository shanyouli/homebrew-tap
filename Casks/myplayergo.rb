cask "myplayergo" do
  arch arm: "arm64", intel: "x64"

  version "0.2.4"
  sha256 arm:   "8d2592f839683748e4a89a6dc593ea8de51150e90cb9de4eda4073812fec1ffd",
         intel: "f851964d7904cf1da33b760fd0e76610cf902ba6c694ba483c3f90a5f128da28"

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
