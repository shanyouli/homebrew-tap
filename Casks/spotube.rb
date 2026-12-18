cask "spotube" do
  version "6.2.0"
  sha256 "fa4d430bbcc32f6eadfd2f4ef265fcc6960873cd82798bf380c37206ce2b53f3"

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
