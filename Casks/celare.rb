# Rendered into Mergemat/homebrew-tap as Casks/celare.rb by
# .github/workflows/release.yml.
cask "celare" do
  version "0.4.9"
  sha256 "1a7fc96348152d8630ddca7b70fbecf257e3a7f7c760e9a091a3e1e8d7d9b3e1"

  url "https://github.com/Mergemat/celare/releases/download/v#{version}/Celare-#{version}.zip"
  name "celare"
  desc "Agent-friendly VPN client for VLESS, VMess, Trojan, Shadowsocks, Hysteria2 and WireGuard"
  homepage "https://github.com/Mergemat/celare"

  depends_on macos: :sonoma

  app "Celare.app"
  binary "#{appdir}/Celare.app/Contents/Resources/celare"

  postflight_steps do
    # The app is signed ad hoc, not notarized; Homebrew already checked the
    # download against the sha256 above.
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Celare.app"]
    # Install (or, on upgrade, replace) the background service. Only sudo
    # steps escape brew's sandbox, which blocks the macOS admin dialog, so
    # without a terminal this fails: the app's Update button and the CLI's
    # next command then say the service is older.
    run "{{appdir}}/Celare.app/Contents/Resources/celare",
        args:         ["service", "install"],
        sudo:         true,
        must_succeed: false
  end

  uninstall script: {
              executable:   "#{appdir}/Celare.app/Contents/Resources/celare",
              args:         ["service", "uninstall"],
              sudo:         true,
              must_succeed: false,
            },
            quit:   "sh.celare.app"

  zap trash: [
    "/Library/Application Support/celare",
    "/Library/Logs/celare",
    "~/.config/celare",
  ]
end
