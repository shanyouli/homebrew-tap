cask "neovide-pure" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.17.7"
  sha256 arm:   "58c48de2d87d2ee396ee119d11b14e29259d9395cd609128613ce3fc2191be84",
         intel: "10a2b79461e3f28fa8deffbfa11c9eb5a001c7843921f516156eb6364945f0a4"

  url "https://github.com/neovide/neovide/releases/download/#{version}/Neovide-#{arch}-apple-darwin.dmg"
  name "Neovide"
  desc "Neovim Client"
  homepage "https://github.com/neovide/neovide"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "neovide"
  depends_on macos: :monterey

  app "Neovide.app"
  binary "#{appdir}/Neovide.app/Contents/MacOS/neovide"

  zap trash: "~/Library/Saved Application State/com.neovide.neovide"
end
