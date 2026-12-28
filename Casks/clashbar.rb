cask "clashbar" do
  arch arm: "apple-silicon", intel: "intel"

  version "0.3.7"
  sha256 arm:   "630b5fe27d46198150f4efd6a0f2e64ed532429bbddaa951a058c16f4393c36c",
         intel: "18d03d3ec2a7082b27fa2f4ea59d4f0a0f71d01705fd5761a849d668118e48ba"

  url "https://github.com/Sitoi/ClashBar/releases/download/v#{version}/ClashBar-#{version}-#{arch}.dmg"
  name "clashbar"
  desc "基于 SwiftUI + AppKit 构建 clash 客户端"
  homepage "https://github.com/Sitoi/ClashBar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ClashBar.app"

  zap trash: [
    "~/Library/Application Support/clashbar",
    "~/Library/Preferences/com.clashbar.plist",
  ]
end
