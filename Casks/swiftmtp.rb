cask "swiftmtp" do
  version "1.4.0"
  sha256 "fc4fa2b33425c6298ac165c94fa35c1d8f413d0012d7a99439272b2034eee7dc"

  url "https://github.com/Neighbor-Z/SwiftMTP/releases/download/v#{version}/SwiftMTP-#{version}.dmg"
  name "SwiftMTP"
  desc "Android file transfer tool with AI assistance"
  homepage "https://neighbor-z.github.io/swiftmtp-website/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "SwiftMTP.app"

  caveats <<~EOS
    SwiftMTP is ad-hoc signed; notarization could not be confirmed. macOS may
    block it on first launch. If needed, allow it in System Settings > Privacy
    & Security.
  EOS
end
