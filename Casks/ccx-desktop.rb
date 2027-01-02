cask "ccx-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "2.11.1"
  sha256 arm:   "39119ef00a995ad6568a6f04ca05f6d2ec175c680ee3a5b6ad524594dde0c049",
         intel: "5b73b878e4885b1a77cca5776d9a03f18b6b33d623aa57627b023f1959195f56"

  url "https://github.com/BenedictKing/ccx/releases/download/v#{version}/CCX-Desktop-#{version}-darwin-#{arch}.dmg"
  name "CCX Desktop"
  desc "Multi-upstream AI API proxy and protocol conversion gateway"
  homepage "https://github.com/BenedictKing/ccx"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "CCX Desktop.app"

  zap trash: [
    "~/Library/Application Support/ccx-desktop",
    "~/Library/Caches/com.ccx.gateway.desktop",
    "~/Library/WebKit/com.ccx.gateway.desktop",
  ]
end
