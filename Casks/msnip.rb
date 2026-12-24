cask "msnip" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.4"
  sha256 arm:   "1b28ae6eed2b10997d9efc13b7380f02b49a7f152d8ed308b9a0acff509a025c",
         intel: "132edcc31abc072557f0e938b7f2d7368a866d5282a0e1b6d9c7b86c21293e65"

  url "https://github.com/xy-tuoren/MSnip/releases/download/v#{version}/MSnip-v#{version}-macOS-#{arch}.zip"
  name "MSnip"
  name "麦截"
  desc "Screenshot, annotation, pinning, recording, OCR and translation tool"
  homepage "https://github.com/xy-tuoren/MSnip"

  depends_on macos: :sonoma

  livecheck do
    url :url
    strategy :github_latest
  end

  app "MSnip.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/MSnip.app"],
        writable_paths: ["MSnip.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Application Support/MSnip",
    "~/Library/Caches/top.xy.msnip",
    "~/Library/LaunchAgents/top.xy.msnip.launch.plist",
  ]
end
