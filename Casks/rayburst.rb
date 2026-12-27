cask "rayburst" do
  arch arm: "aarch64", intel: "x64"

  version "4.1.4"
  sha256 arm:   "0044cc1622040924a94d9ea408d600b303a057bbac7a4a9804e5c37e006d2023",
         intel: "45d40ec6cc244b51d61487da0023f281a025702b826301a9d9d1817980352d26"

  url "https://github.com/AnInsomniacy/rayburst/releases/download/v#{version}/Rayburst_#{version}_#{arch}.dmg"
  name "Rayburst"
  desc "Open-source download manager for HTTP, BitTorrent, HLS and DASH"
  homepage "https://rayburst.pages.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Rayburst.app"

  zap trash: [
    "~/Library/Application Support/dev.aninsomniacy.rayburst",
    "~/Library/Caches/dev.aninsomniacy.rayburst",
    "~/Library/WebKit/dev.aninsomniacy.rayburst",
  ]

  caveats <<~EOS
    Rayburst builds are ad-hoc signed and not notarized. macOS may block the
    first launch; follow the upstream README's instructions for an app marked
    as damaged to remove its quarantine attribute.

    `brew uninstall --zap rayburst` deletes Rayburst's settings, download
    history, task restoration data, and media captures, plus its cache and
    WebKit data. It does not target user-selected download folders.
  EOS
end
