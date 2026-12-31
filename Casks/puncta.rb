cask "puncta" do
  version "0.1.0"
  sha256 "5e723fc0de3a5e2c10327884cddec1c6d3a47582133c34007ddd5239a9818bb7"

  url "https://github.com/Wsz-h/Puncta/releases/download/v#{version}/Puncta-#{version}-macOS-arm64.dmg"
  name "Puncta"
  desc "Customize the Finder context menu with quick actions and file tools"
  homepage "https://github.com/Wsz-h/Puncta/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Puncta.app"

  uninstall launchctl: "com.puncta.macos",
            quit:      "com.puncta.macos"

  zap trash: [
    "~/Library/Containers/com.puncta.macos.extension",
    "~/Library/LaunchAgents/com.puncta.macos.plist",
  ]

  caveats <<~EOS
    Puncta is ad-hoc signed and not notarized: on first launch macOS may block
    it. Right-click the app and choose Open, or allow it in System Settings >
    Privacy & Security.

    Enable the Finder extension in System Settings > Privacy & Security >
    Extensions > Finder Extensions (or Added Extensions) to use the context menu.

    `brew uninstall --zap` removes saved settings, imported templates, image
    presets, favorite folders, custom apps, and the login item LaunchAgent.
  EOS
end
