cask "winc" do
  arch arm: "arm64", intel: "x64"

  version "0.2.991"
  sha256 arm:   "f766b967e6c5bb4262a84dd4ed74887eb718e1f67a3bd861513e09d42f7bc403",
         intel: "f2aeafd01650cb323cd7607d303932af5c73bb510144a49bb3b0eb67120e639f"

  url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-#{arch}.dmg"
  name "Winc"
  desc "Native code editor built with Rust"
  homepage "https://winc.si/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "winc.app"

  zap trash: "~/Library/Application Support/winc"
end
