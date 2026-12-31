cask "ccx-desktop" do
  arch arm: "arm64", intel: "amd64"

  version "2.11.0"
  sha256 arm:   "b600aa422fd7d90bb9bbdb5723bb7b5034245bcecce8efbd552684b4365990f6",
         intel: "d51f48939f66366aeabc138675a56e112a41ce633f28730d703385ece388de17"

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
