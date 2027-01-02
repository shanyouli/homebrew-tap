cask "notfinder" do
  version "0.1.35"
  sha256 "acb98fcdbda9a33091d8f5a6773e431444be678aac70e29a0eb332391527fa02"

  url "https://github.com/PendelinP/NotFinder/releases/download/v#{version}/NotFinder-#{version}.dmg"
  name "NotFinder"
  desc "Finder replacement with dual-pane file management and comparison"
  homepage "https://github.com/PendelinP/NotFinder"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "NotFinder.app"

  zap trash: "~/Library/Preferences/io.github.pendelinp.notfinder.plist"
end
