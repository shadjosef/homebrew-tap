cask "splbar" do
  version "0.3.1"
  sha256 "44e40132c762d02dd7a41e1107e628870186fb28376966ec1c5f7d7e7e159036"

  url "https://github.com/shadjosef/splbar/releases/download/v#{version}/SPLBar-#{version}-universal.zip"
  name "SPLBar"
  desc "Native macOS menu-bar calibrated headphone & IEM dB(A) SPL meter and hearing guard"
  homepage "https://github.com/shadjosef/splbar"

  depends_on macos: ">= :sonoma"

  app "SPLBar.app"

  caveats <<~EOS
    Prebuilt SPLBar releases are ad-hoc signed (no paid Apple Developer notarization).
    On macOS 15+ (Sequoia/Tahoe), install with --no-quarantine:
      brew install --cask --no-quarantine shadjosef/tap/splbar
    Or clear the quarantine flag after installing:
      xattr -dr com.apple.quarantine /Applications/SPLBar.app
    (Or allow once via System Settings -> Privacy & Security -> Open Anyway.)
  EOS

  zap trash: [
    "~/Library/Application Support/SPLBar",
    "~/Library/Preferences/com.shadjosef.splbar.plist",
  ]
end
