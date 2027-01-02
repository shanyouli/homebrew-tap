cask "shuffle" do
  version "0.6.1"
  sha256 "33a434519f039a41963ce2748f8514a1688fda9b03c1e95137333437ed07d0d8"

  url "https://github.com/WizenPainter/shuffle/releases/download/v#{version}/Shuffle-#{version}.dmg"
  name "Shuffle"
  desc "File manager for local, network and remote files"
  homepage "https://github.com/WizenPainter/shuffle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Shuffle.app"

  zap trash: "~/Library/Preferences/com.shuffle.app.plist"
end
