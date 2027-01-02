cask "openidea" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.64"
  sha256 arm:   "e1166189e14caa847c61d7bcfd316fe2bdaa0ee958daf1c2a1a0e1ab20e6b034",
         intel: "29522318b4e4c99ca06eac4d7bf691998337903dc6a25cbbb6825fe6bcbe8cab"

  url "https://github.com/l0ng-ai/openidea/releases/download/v#{version}/OpenIDEA_#{version}_#{arch}.dmg"
  name "OpenIDEA"
  desc "IDE inspired by IntelliJ IDEA, rebuilt in Rust"
  homepage "https://openidea.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "OpenIDEA.app"
  binary "#{appdir}/OpenIDEA.app/Contents/Resources/bin/openidea"

  zap trash: [
    "~/Library/Application Support/ai.l0ng.openidea",
    "~/Library/Caches/ai.l0ng.openidea",
    "~/Library/HTTPStorages/ai.l0ng.openidea",
    "~/Library/Logs/ai.l0ng.openidea",
    "~/Library/Preferences/ai.l0ng.openidea.plist",
    "~/Library/Saved Application State/ai.l0ng.openidea.savedState",
    "~/Library/WebKit/ai.l0ng.openidea",
  ]
end
