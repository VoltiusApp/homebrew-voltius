cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.88.0"
  sha256 arm:   "787c5a68494f7851fe5c547902738565e935466a3d43f80841ff4222980d2e95",
         intel: "b41c140e2075429ba7b004fe3604e17144f1c87d3ff9352dfe37e468b6280295"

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
