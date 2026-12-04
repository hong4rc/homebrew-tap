cask "glowkey" do
  version "0.2.0"
  sha256 "43bfe14972cfb43cbaa95bf01fd07d0b17af7f9beb9f37a019a5692a7647b431"

  url "https://github.com/hong4rc/glowkey/releases/download/v#{version}/GlowKey-#{version}.dmg"
  name "GlowKey"
  desc "Vietnamese input method in the style of UniKey"
  homepage "https://github.com/hong4rc/glowkey"

  # 13.0 is what the bundle declares (LSMinimumSystemVersion), not a guess.
  # A bare symbol, not the string form: `">= :ventura"` is deprecated and warns
  # on every install, and omitting the stanza entirely fails `brew audit`.
  depends_on macos: :ventura

  app "GlowKey.app"

  # GlowKey is a background agent holding a CGEventTap. Replacing the bundle
  # underneath a running tap leaves two taps processing every keystroke, so quit
  # it before upgrading or uninstalling rather than after.
  uninstall quit: "io.glowkey.GlowKey"

  # Paths read from settings_store.rs and log.rs, not assumed.
  zap trash: [
    "~/Library/Application Support/GlowKey",
    "~/Library/Logs/GlowKey",
  ]

  caveats <<~EOS
    GlowKey is signed with the project's own certificate, not notarized by
    Apple, so macOS will refuse to open it until you clear the quarantine flag
    once:

      xattr -dr com.apple.quarantine /Applications/GlowKey.app

    It then needs Accessibility permission (System Settings > Privacy & Security
    > Accessibility) to wrap your keyboard layout. The app asks on first launch.

    The grant follows that certificate, so later upgrades keep it. Version 0.1.0
    was signed differently: if GlowKey keeps waiting for the permission while
    the switch is on, remove it from the list and add it again.
  EOS
end
