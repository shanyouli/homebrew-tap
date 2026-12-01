cask "winc" do
  arch arm: "arm64", intel: "x64"

  version "0.2.145"
  sha256 arm:   "cd28c607f4ac78f3dfc5f70f3ffb73b8e8b39d6bd61bd960e43ed3eb3c582d4a",
         intel: "fdf19a70903be787e373d62d85d147bd48430592e938dc50de7eca3be9129d90"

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
