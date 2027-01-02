cask "lino-browser" do
  version "1.8.1"
  sha256 "0f9b21ca1772c7051ec4424265a928d32c9906fd42974adffaf3c473a9835de8"

  url "https://github.com/the-lino/LinoBrowser/releases/download/v#{version}/Lino-Browser-#{version}.dmg"
  name "Lino Browser"
  desc "Native WebKit browser with isolated Spaces, proxy routing, extensions and AI"
  homepage "https://thelino.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Lino.app"

  caveats <<~EOS
    Lino Browser is ad-hoc signed and not notarized. macOS may block it on first
    launch; allow it in System Settings > Privacy & Security if needed.
  EOS
end
