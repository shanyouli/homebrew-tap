cask "luvia" do
  version "0.7.18"
  sha256 "6636bf770b1aef671f97206c2c8a4d431016b94d68b734bdf9d39c4e7d99fa87"

  url "https://github.com/orbcast/luvia/releases/download/v#{version}/luvia-#{version}-arm64.dmg"
  name "Luvia"
  desc "Native video player with discovery browsing and a media library"
  homepage "https://github.com/orbcast/luvia/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Luvia.app"

  caveats <<~EOS
    Luvia is ad-hoc signed and notarization could not be confirmed. macOS may
    block it on first launch; allow it under System Settings > Privacy & Security.
  EOS
end
