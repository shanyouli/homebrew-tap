cask "spacepreview" do
  arch arm: "arm64", intel: "x64"

  version "0.10.29"
  sha256 arm:   "0c53e1b6cc243938627122f085b5598bbbe96f03c5397ec9b40757f2fafda7f4",
         intel: "971f7c9759682ce80edbdcc9e8943a1756936bb0518b15d313a783d4f341794f"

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
