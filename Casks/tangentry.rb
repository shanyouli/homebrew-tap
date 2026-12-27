cask "tangentry" do
  version "0.0.3.6"
  sha256 "67240a2fde67f4c23e9d6264e1eb327cb9ee876ae06544ec127c7daef40227d8"

  url "https://github.com/mu-zi-lee/Tangentry/releases/download/v#{version}/Tangentry-#{version}-macos-arm64.dmg"
  name "Tangentry"
  desc "Local-first reader and note-taking app for online content"
  homepage "https://github.com/mu-zi-lee/Tangentry/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Tangentry.app"

  zap trash: "~/Library/Application Support/Tangentry"

  caveats <<~EOS
    The Tangentry library, notes, and settings are stored in
    ~/Library/Application Support/Tangentry. Running `brew uninstall --zap tangentry`
    permanently removes this local data. The app's notarization status could not
    be confirmed. macOS may block the first launch; right-click the app and
    choose Open, or allow it under System Settings > Privacy & Security.
  EOS
end
