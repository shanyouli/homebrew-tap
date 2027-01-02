cask "glim" do
  version "0.3.8"
  sha256 "1462cb445b38510337b6e536f3b4a7b96d0da66830b4bbdb3049cfd2305be92c"

  url "https://github.com/glimapp/glim/releases/download/v#{version}/Glim-#{version}-macos-arm64.dmg"
  name "Glim"
  desc "Multi-format file viewer for AI-generated files, projects and data"
  homepage "https://glimapp.github.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Glim.app"

  zap trash: "~/Library/Preferences/io.github.glimapp.glim.plist"

  caveats <<~EOS
    Glim is ad-hoc signed and not notarized. macOS may block it on first
    launch; allow it in System Settings > Privacy & Security if needed.
  EOS
end
