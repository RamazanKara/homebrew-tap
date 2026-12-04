cask "nightjar" do
  arch arm: "arm64", intel: "x86_64"

  version "7.3.1"
  sha256 arm:   "80668152810e73c7479cb0812bb41ceaca6c7ea049e2e8667020ccdbd61dbbba",
         intel: "587a0721e911f5e007b95c5aa1e5e051b22bc9c61bc33bb88ae56927681ff720"

  url "https://github.com/RamazanKara/nightjar/releases/download/v#{version}/nightjar-desktop-#{version}-macos-#{arch}.zip"
  name "Nightjar"
  desc "Moonlight-protocol game-streaming client"
  homepage "https://github.com/RamazanKara/nightjar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Nightjar.app"

  zap trash: [
    "~/Library/Application Support/Nightjar",
    "~/Library/Preferences/io.github.ramazankara.nightjar.macos.plist",
    "~/Library/Saved Application State/io.github.ramazankara.nightjar.macos.savedState",
  ]

  caveats <<~EOS
    Nightjar is ad-hoc signed and not notarized by Apple.
    If macOS Gatekeeper blocks launch, install with `--no-quarantine` or run:
      xattr -dr com.apple.quarantine "/Applications/Nightjar.app"
  EOS
end
