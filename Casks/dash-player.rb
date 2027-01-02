cask "dash-player" do
  version "7.8.2"
  sha256 "f3d95cac4ae0262dd19ae78466895a64851063b718a530a6cd5877098a4e0746"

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
