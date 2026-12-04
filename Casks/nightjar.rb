cask "nightjar" do
  arch arm: "arm64", intel: "x86_64"

  version "7.3.0"
  sha256 arm:   "813535664e3d3176368a41bf84b6a63a25342a08fa59350ce28cd0339db35074",
         intel: "eade2b46ac563c5897d739aa264772a7f987ec31666194308712c5c349671542"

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
