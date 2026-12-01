cask "dash-player" do
  arch arm: "arm64", intel: "x64"

  version "6.23.0"
  sha256 arm:   "51ac07dcd0e434d68b3819145238316391f4b062e16b402b9d4c6c9b6a69481d",
         intel: "604cc4c80596b5259ef7654a5e9f23bdb16d467c8c7eb089713d97d814054a5a"

  url "https://github.com/solidSpoon/DashPlayer/releases/download/v#{version}/DashPlayer-#{version}-#{arch}.dmg"
  name "dash-player"
  desc "为英语学习者量身打造的视频播放器，助你通过观看视频、沉浸真实语境，轻松提升英语水平"
  homepage "https://github.com/solidSpoon/DashPlayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "DashPlayer.app"
end
