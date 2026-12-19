cask "dash-player" do
  version "7.1.1"
  sha256 "97c250c2a0bcea420f3274cfaee4ddea1481e2aa6d0e849afc06224c8c69f60b"

  # NOTE: 某些 dash-player 没有打包对应 dmg
  url "https://github.com/solidSpoon/DashPlayer/releases/download/v#{version}/DashPlayer-#{version}-arm64.dmg"
  name "dash-player"
  desc "为英语学习者量身打造的视频播放器，助你通过观看视频、沉浸真实语境，轻松提升英语水平"
  homepage "https://github.com/solidSpoon/DashPlayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "DashPlayer.app"
end
