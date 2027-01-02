cask "windinput" do
  version "0.137.0"
  sha256 "a33f443431f54aecb798ee865821e83db4d7ddeef78e41f857b13fa289102051"

  url "https://github.com/huanfeng/WindInput/releases/download/v#{version}/WindInput-#{version}-macOS.pkg"
  name "WindInput"
  desc "Chinese input method"
  homepage "https://windinput.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  pkg "WindInput-#{version}-macOS.pkg"

  uninstall_preflight_steps do
    run "/bin/bash", args: ["-c", <<~EOS]
      set -e
      sudo /bin/rm -rf "/Library/Input Methods/WindInput.app"
      if /usr/bin/grep -qF '# WindInput command line entry' /usr/local/bin/wind_input 2>/dev/null; then
        sudo /bin/rm -f /usr/local/bin/wind_input
      fi
      uninstaller="$HOME/Applications/卸载清风输入法.app/Contents/Resources/do_uninstall.sh"
      if [ -x "$uninstaller" ]; then
        "$uninstaller"
      fi
    EOS
  end

  uninstall pkgutil: "to.feng.windinput.installer",
            trash:   "~/Applications/卸载清风输入法.app"

  caveats <<~EOS
    The installer is not notarized. If Gatekeeper blocks it, Control-click the package and choose Open.
    After installation, add WindInput in System Settings > Keyboard > Text Input > Edit.
  EOS
end
