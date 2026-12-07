cask "dash-player" do
  arch arm: "arm64", intel: "x64"

  version "6.28.0"
  sha256 arm:   "fd9f1bfe935eb892ca074d0fb7b638c3aba372698f94aec2ab42eb581c9ac02f",
         intel: "4d7703beb6be392c8d5f72cd648e949ad315fb41cd5615ad18ef7474685bfd9f"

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
