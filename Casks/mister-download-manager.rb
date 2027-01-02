cask "mister-download-manager" do
  version "0.6.1"
  sha256 "daf5bba9ac775323e5ed3413c12fdbe3aea82e6df35953121ccb45f3a02ec96f"

  url "https://github.com/anefzaoui/misterdownloadmanager/releases/download/v#{version}/MisterDownloadManager-#{version}-macos-arm64.dmg"
  name "Mister Download Manager"
  desc "Download manager with multi-connection transfers, torrents and video downloads"
  homepage "https://misterdownloadmanager.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Mister Download Manager.app"

  caveats <<~EOS
    Mister Download Manager is ad-hoc signed and not notarized. macOS may block
    it on first launch; allow it under System Settings > Privacy & Security.
  EOS
end
