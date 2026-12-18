cask "spacepreview" do
  arch arm: "arm64", intel: "x64"

  version "0.10.27"
  sha256 arm:   "7ae44271e95c6040673bde0b22d02b413d43e41d25b7419f2d0cdd6c8710dc63",
         intel: "2373733c46f1bec0924ecfff6b50e291864343958a15dbb08a8a267d3ee8b8ec"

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
