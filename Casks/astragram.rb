cask "astragram" do
  arch arm: "arm64", intel: "x64"

  version "7.5.3.8"
  sha256 arm:   "746831735d04f7b70c7a3a94cee46a5b57c2759833b68ee86a47e613bf1f7fbf",
         intel: "e137a3549c347d1b1207b1c2ce37a63c11da0d9434386867830cf4f5b6c6aa88"

  url "https://github.com/Kindness-Net/AstraGram-Desktop/releases/download/v#{version}/AstraGram-v#{version}-macos-#{arch}.zip"
  name "AstraGram"
  desc "Unofficial Telegram client with a modern desktop interface"
  homepage "https://github.com/Kindness-Net/AstraGram-Desktop/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "AstraGram.app"

  caveats <<~EOS
    The app has no signing team, and notarization could not be confirmed.
    If Gatekeeper blocks the first launch, Control-click the app and choose Open.
  EOS
end
