cask "winc" do
  arch arm: "arm64", intel: "x64"

  version "0.2.719"
  sha256 arm:   "237a05e845544959c77f7b3dd19afbade527aa74186baa1f79dcadb4f86a34bb",
         intel: "b064aab985fa06fc930feabb56b6b4acf54d8523c020948b4c98da9a164c9db8"

  url "https://github.com/DEEIX-AI/Winc/releases/download/v#{version}/Winc-#{version}-macos-#{arch}.dmg"
  name "Winc"
  desc "Native code editor built with Rust"
  homepage "https://winc.si/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "winc.app"

  zap trash: "~/Library/Application Support/winc"
end
