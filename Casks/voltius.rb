cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.100.0"
  sha256 arm:   "5dd80ab37a0a326bec9d64ebb0690960b87382569b23c1f7028ae322b2a1effb",
         intel: "46751b6da7148774516ff62e425b353b5c91e256e81183ad525b9506f3671124"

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
