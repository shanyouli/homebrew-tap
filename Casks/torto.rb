cask "torto" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.1"
  sha256 arm:   "9231ee05b54c594e7ec688dfbcd97c2f4e79348f48fe189f38f50ddb2ac436e3",
         intel: "5be3b2bae0177f5cd33f83bce44637cbb06185e93816055e591fb6837c09fed0"

  url "https://github.com/TortoTech/torto/releases/download/v#{version}/Torto-#{version}-macos-#{arch}.dmg"
  name "Torto"
  desc "Native ebook reader with Focus Mode for DRM-free books"
  homepage "https://github.com/TortoTech/torto/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Torto.app"

  caveats <<~EOS
    Torto stores imported books and reading data locally. This cask does not
    remove app data on uninstall; the exact default data path was not confirmed.
    See the upstream macOS migration guide for profile and portable-mode details.
  EOS
end
