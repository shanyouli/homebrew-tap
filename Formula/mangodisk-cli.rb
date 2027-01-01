class MangodiskCli < Formula
  desc "Safety-first disk cleanup command-line tool"
  homepage "https://mangodisk.app/"
  url "https://github.com/harry0703/MangoDisk/releases/download/v3.0.3/MangoDisk-3.0.3-macos-cli.tar.gz"
  sha256 "351dc48a0c8f9e1d092efa22fdc92cf0dce7f4e84a579519ccd40a9e198c648d"
  license "GPL-3.0-only"

  livecheck do
    url "https://github.com/harry0703/MangoDisk"
    strategy :github_latest
  end

  depends_on :macos

  def install
    bin.install "mangodisk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mangodisk --version")
    assert_match "clean", shell_output("#{bin}/mangodisk --help")
  end
end
