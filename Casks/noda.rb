cask "noda" do
  version "0.1.6"
  sha256 "65c8f8971ca9b8647ea4c598c3b219524cde99d4016afdcfa29c000586f85a07"

  url "https://github.com/woodti/noda/releases/download/v#{version}/Noda-#{version}-arm64.dmg"
  name "Noda"
  name "诺达画板"
  desc "Pure Swift local-first AI whiteboard & diagramming app for macOS"
  homepage "https://github.com/woodti/noda"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Noda.app"

  zap trash: [
    "~/Library/Caches/app.noda.mac",
    "~/Library/Preferences/app.noda.mac.plist",
    "~/Library/Saved Application State/app.noda.mac.savedState",
  ]
end
