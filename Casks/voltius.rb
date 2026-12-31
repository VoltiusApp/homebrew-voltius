cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.101.0"
  sha256 arm:   "9ba68dc37cefcab616b83890916eaff7a827f575bf6c8b908ba3c890bc10e826",
         intel: "768b55c62eb76f5b6a273e225b9e01b1736cff00de781bcccc97ac830e8a416a"

  url "https://github.com/VoltiusApp/voltius/releases/download/v#{version}/Voltius_#{version}_#{arch}.dmg"
  name "Voltius"
  desc "Cross-platform SSH client and terminal"
  homepage "https://voltius.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Voltius.app"
  binary "#{appdir}/Voltius.app/Contents/MacOS/voltius-cli"
end
