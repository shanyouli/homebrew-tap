cask "ziplyn" do
  version "1.1.1"
  sha256 "ef8cc1bd6c908be2ebc49b850a34e35bb455d1a425b24780724dcecbcc7208a0"

  url "https://github.com/Astral-Yang/ziplyn/releases/download/v#{version}/Ziplyn-#{version}-macos-arm64.dmg"
  name "Ziplyn"
  desc "Desktop archive manager"
  homepage "https://github.com/Astral-Yang/ziplyn/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Ziplyn.app"

  caveats <<~EOS
    Apple notarization could not be confirmed. If Gatekeeper blocks the app, Control-click it and choose Open.
  EOS
end
