cask "nightjar" do
  version "8.1.0"
  sha256 "96df70c61c9007e4e464dc9f3dbc9554f72f1aad14dad35c313e69e3620916a7"

  url "https://github.com/RamazanKara/nightjar/releases/download/v#{version}/nightjar-desktop-#{version}-macos-universal.dmg"
  name "Nightjar"
  desc "Moonlight-protocol game-streaming client"
  homepage "https://github.com/RamazanKara/nightjar"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Nightjar's own Update now replaces the app in place.
  auto_updates true
  depends_on macos: ">= :ventura"

  app "Nightjar.app"

  # The launchd job and the three root-owned files are Nightjar's USB helper, which Nightjar
  # installs when a USB device macOS keeps is first forwarded, and removes from its stream
  # controls. Only a zap removes them: an upgrade keeps the helper and what it was allowed.
  zap launchctl: "io.github.ramazankara.nightjar.usb-helper",
      delete:    [
        "/Library/Application Support/Nightjar/usb-approved",
        "/Library/LaunchDaemons/io.github.ramazankara.nightjar.usb-helper.plist",
        "/Library/PrivilegedHelperTools/io.github.ramazankara.nightjar.usb-helper",
      ],
      trash:     [
        "~/Library/Application Support/Nightjar",
        "~/Library/Preferences/io.github.ramazankara.nightjar.macos.plist",
        "~/Library/Saved Application State/io.github.ramazankara.nightjar.macos.savedState",
      ],
      rmdir:     "/Library/Application Support/Nightjar"

  caveats <<~EOS
    Nightjar is ad-hoc signed and not notarized by Apple.
    If macOS blocks the first start, open Nightjar, close the warning, then choose
    Open Anyway under System Settings > Privacy & Security and confirm.
  EOS
end
