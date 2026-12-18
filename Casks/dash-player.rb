cask "dash-player" do

  version "6.28.0"
  sha256 "fd9f1bfe935eb892ca074d0fb7b638c3aba372698f94aec2ab42eb581c9ac02f"

  # NOTE: 某些 dash-player 没有打包对应 dmg
  url "https://github.com/solidSpoon/DashPlayer/releases/download/v#{version}/DashPlayer-#{version}-arm64.dmg"
  name "dash-player"
  desc "为英语学习者量身打造的视频播放器，助你通过观看视频、沉浸真实语境，轻松提升英语水平"
  homepage "https://github.com/solidSpoon/DashPlayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "DashPlayer.app"
end
