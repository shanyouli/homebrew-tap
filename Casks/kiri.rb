cask "kiri" do
  version "0.4.0"
  sha256 "03dd795f33f4081b4a79117e33546ddc61e770824d32e424dca02300b856e67a"

  url "https://github.com/libracoder/kiri/releases/download/v#{version}/Kiri-#{version}-arm64.dmg"
  name "Kiri"
  desc "Virtual machine, container, and archive management desktop application"
  homepage "https://github.com/libracoder/kiri/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Kiri.app"

  zap trash: [
    "~/Library/Caches/dev.kiri.app",
    "~/Library/Preferences/dev.kiri.app.plist",
    "~/Library/WebKit/dev.kiri.app",
  ]
end
