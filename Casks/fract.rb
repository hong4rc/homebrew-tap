cask "fract" do
  version "0.1.0"
  sha256 "7711a9222201123fc76bc6d2006a1f75f71d6f6cfad6d90ae655015e9373140e"

  url "https://github.com/hong4rc/fract/releases/download/v#{version}/Fract-#{version}.zip"
  name "Fract"
  desc "Tiling window manager that understands AeroSpace configs"
  homepage "https://github.com/hong4rc/fract"

  # The bundle declares LSMinimumSystemVersion 14.0 and holds an Apple
  # Silicon binary only.
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Fract.app"
  binary "#{appdir}/Fract.app/Contents/MacOS/fract"

  # Fract is signed with its own certificate, not notarized, so macOS would
  # refuse to open it ("could not verify ... free of malware") while the
  # download's quarantine flag is set. Clear it on install and upgrade.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Fract.app"]
  end

  # The daemon brings every hidden window back when it quits, so it is
  # stopped before the bundle is replaced or removed. The login service is
  # left alone: an upgrade runs this too, and would otherwise remove it.
  uninstall quit: "dev.fract.Fract"

  # Paths from crates/fract/src/paths.rs. The config in ~/.config/fract stays.
  zap trash: [
    "~/Library/Application Support/Fract",
    "~/Library/LaunchAgents/dev.fract.Fract.plist",
    "~/Library/Logs/Fract",
  ]

  caveats <<~EOS
    Open Fract.app and allow it in System Settings > Privacy & Security
    > Accessibility. The grant survives upgrades: every release is signed
    with the same certificate.

    Without a config of its own, Fract converts ~/.aerospace.toml on its
    first start. Quit AeroSpace first; tile with: fract enable on
    Start at login: fract service install
    After an upgrade, open Fract.app again (or log out and in).
    Before uninstalling: fract service uninstall
  EOS
end
