cask "rox" do
  version "2.5.6"
  sha256 "8699a69c09d602972c59a082953e51d810ef1687636b8179fef069f8e6721745"

  url "https://github.com/zealsprince/rox/releases/download/v#{version}/rox-#{version}-macos-aarch64.dmg"
  name "Rox"
  desc "Modern native music player with audio visualization"
  homepage "https://rox.music/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "rox.app"
end
