cask "bilikit" do
  version "1.10.5,31"
  sha256 "fc65e4fa300ea7ee47890a85f94a96d0baef3544fabb1b1ad3b14d8091669341"

  url "https://github.com/shiinayane/BiliKit-Mac/releases/download/v#{version.csv.first}/BiliKit-#{version.csv.first}-#{version.csv.second}-arm64.dmg"
  name "BiliKit"
  desc "Native unofficial Bilibili client"
  homepage "https://github.com/shiinayane/BiliKit-Mac"

  livecheck do
    url "https://updates.shiinayane.com/appcast.xml", user_agent: :browser
    strategy :sparkle
  end

  auto_updates false
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "BiliKit.app"

  zap trash: [
    "~/Library/Application Scripts/com.shiinayane.BiliKit",
    "~/Library/Containers/com.shiinayane.BiliKit",
  ]
end
