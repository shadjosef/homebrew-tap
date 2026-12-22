cask "splbar" do
  version "0.3.0"
  sha256 "06454e1ebc32e20e464b3db3a29d647c2c2695f10d8f9a5a7225f687a529a320"

  url "https://github.com/shadjosef/splbar/releases/download/v#{version}/SPLBar-#{version}-universal.zip"
  name "SPLBar"
  desc "Native macOS menu-bar calibrated headphone & IEM dB(A) SPL meter and hearing guard"
  homepage "https://github.com/shadjosef/splbar"

  depends_on macos: ">= :sonoma"

  app "SPLBar.app"

  zap trash: [
    "~/Library/Application Support/SPLBar",
    "~/Library/Preferences/com.shadjosef.splbar.plist",
  ]
end
