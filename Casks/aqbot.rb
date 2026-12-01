cask "aqbot" do
  arch arm: "aarch64", intel: "x64"

  version "0.0.167"
  sha256 arm:   "7a51da1480c41a42538aa93fbc14a08c56680fce0408cf621b9d5ffee64f3c02",
         intel: "51a42166351733a8994f65c46b4e97de0525bf43b2493df3609ee388302591b7"

  url "https://github.com/AQBot-Desktop/AQBot/releases/download/v#{version}/AQBot_#{version}_#{arch}.dmg"
  name "aqbot"
  desc "Lightweight, high-performance AI dialogue + AI Agent + AI gateway desktop client"
  homepage "https://github.com/AQBot-Desktop/AQBot"

  # Documentation: https://docs.brew.sh/Brew-Livecheck
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "AQBot.app"

  zap trash: [
    "~/Library/Caches/top.aqbot.desktop",
    "~/Library/Preferences/top.aqbot.desktop.plist",
    "~/Library/WebKit/top.aqbot.desktop",
  ]
end
