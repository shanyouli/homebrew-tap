cask "runvitra" do
  version "0.1.2"
  sha256 "d7b86d6cc1de6907e59b38735bf75c18be76c3180ba8f1a8b80960f4455a1809"

  url "https://github.com/hjxwz123/Runvitra/releases/download/v#{version}/Runvitra.zip"
  name "Runvitra"
  desc "Process, performance, fan, startup item, service, and user manager"
  homepage "https://github.com/hjxwz123/Runvitra/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Runvitra.app"
end
