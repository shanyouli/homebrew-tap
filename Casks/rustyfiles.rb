cask "rustyfiles" do
  version "1.3.5"
  sha256 "5d96e4262d9853b3aa594ea08cb69fc6297093b9869c040b706127a2e25a4980"

  url "https://github.com/gelenmedya/rustyfiles/releases/download/v#{version}/rustyfiles-mac.dmg"
  name "RustyFiles"
  desc "File manager with tabs, dual panes and server connections"
  homepage "https://github.com/gelenmedya/rustyfiles"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "rustyfiles.app"

  zap trash: "~/Library/Preferences/com.rustyfiles.mac.plist"
end
