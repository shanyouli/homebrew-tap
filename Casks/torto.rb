cask "torto" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.0"
  sha256 arm:   "66daf7c5aab647e2cde4a26048306b37fbd63eb489189f99807f20a2831d514e",
         intel: "4c9c9407842fc5e3120ec7297d4efb078a789e7a65fb47b970e8c6e332f736b5"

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
