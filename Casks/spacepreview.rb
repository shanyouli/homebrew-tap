cask "spacepreview" do
  arch arm: "arm64", intel: "x64"

  version "0.10.28"
  sha256 arm:   "dd0c67e9c3b2f9f0b9d809e42fa98480f82417564942ae8ba63d44350a39f4ba",
         intel: "004de206723c013ee189fc74e4ff2761c12720afb089ce055b1289a008416dc0"

  url "https://github.com/likehao19/SpacePreview/releases/download/v#{version}/SpacePreview-#{version}-macos-#{arch}.dmg"
  name "SpacePreview"
  desc "Quiet, local-first file previewer for documents, images, code and archives"
  homepage "https://spacepreview.likh.cn/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "SpacePreview.app"

  zap trash: [
    "~/Library/Application Support/com.spacepreview.desktop",
    "~/Library/Caches/com.spacepreview.desktop",
    "~/Library/LaunchAgents/SpacePreview.plist",
    "~/Library/Preferences/com.spacepreview.desktop.plist",
    "~/Library/Saved Application State/com.spacepreview.desktop.savedState",
    "~/Library/WebKit/com.spacepreview.desktop",
  ]

  caveats <<~EOS
    The app is ad-hoc signed and not notarized yet: the first launch may be
    blocked by Gatekeeper. Right-click the app and choose Open, or allow it
    under System Settings > Privacy & Security.
    Reading the selection from Finder/QSpace Pro needs Accessibility and
    Finder Automation permissions, which must be granted manually on first use.
  EOS
end
