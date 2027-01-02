cask "gui-for-singbox" do
  arch arm: "arm64", intel: "amd64"

  version "2.0.0-dev"
  sha256 arm:   "5d04008fae8d5d5bb48b3ed01d7ae02f7952fbed177b176a1d1dc7f2a0a6fffd",
         intel: "0fe3d4f6e970bf3a57b182dee2ff1b252be4f7a8e452db75ed005cbdcbf04d42"

  url "https://github.com/GUI-for-Cores/GUI.for.SingBox/releases/download/v#{version}/GUI.for.SingBox-darwin-#{arch}.zip"
  name "gui-for-singbox"
  desc "Singbox client"
  homepage "https://github.com/GUI-for-Cores/GUI.for.SingBox"

  livecheck do
    url :url
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+(?:-(?:Alpha|dev)(?:(?:-|\.)\d+)?)?)$/i)
  end

  depends_on macos: :ventura

  app "GUI.for.SingBox.app"

  zap trash: [
    "~/Library/Caches/com.wails.GUI.for.SingBox",
    "~/Library/Preferences/com.wails.GUI.for.SingBox.plist",
    "~/Library/Saved Application State/com.wails.GUI.for.SingBox.savedState",
    "~/Library/WebKit/com.wails.GUI.for.SingBox",
  ]
end
