cask "spotube" do
  version "6.3.0"
  sha256 "e74716cd9936ef6ca4e5775ed9a0ab80fd32f27634bf608897d7805d250eac14"

  url "https://github.com/team-spotube/spotube/releases/download/v#{version}/Spotube-macos-apple-silicon.dmg"
  name "Spotube"
  desc "Open source Spotify client"
  homepage "https://spotube.krtirtho.dev/"

  livecheck do
    url "https://github.com/KRTirtho/spotube"
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Spotube.app"

  zap trash: [
    "~/Library/Application Scripts/oss.krtirtho.spotube",
    "~/Library/Containers/oss.krtirtho.spotube",
  ]
end
