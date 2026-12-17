cask "runvitra" do
  version "0.1.1"
  sha256 "e541441dd5f9374ef3412e888491a308a57c85433820fed65eb47c5b5528c429"

  url "https://github.com/hjxwz123/Runvitra/releases/download/v#{version}/Runvitra.zip"
  name "Runvitra"
  desc "native macOS task manager for processes, performance, fans, startup items, services, and users"
  homepage "https://github.com/hjxwz123/Runvitra/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Runvitra.app"
end
