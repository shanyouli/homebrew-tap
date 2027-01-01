cask "vproxy" do
  version "1.17.23"
  sha256 "e6c04d660974628bc74dfb60421e269a7e484fc21983e586800f5780f5e27202"

  url "https://github.com/mateo-ki/vproxy/releases/download/v#{version}/vproxy-#{version}-darwin-universal.dmg"
  name "VProxy"
  desc "Cross-platform proxy client with subscription and rule management"
  homepage "https://github.com/mateo-ki/vproxy/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "VProxy.app"

  uninstall launchctl: "com.mateoki.vproxy.login",
            quit:      "com.mateoki.vproxy"

  zap trash: [
    "~/Library/Application Support/vproxy",
    "~/Library/LaunchAgents/com.mateoki.vproxy.login.plist",
  ]

  caveats <<~EOS
    `brew uninstall --zap` removes VProxy's saved settings, databases, logs,
    downloaded proxy cores, and login startup entry.
  EOS
end
