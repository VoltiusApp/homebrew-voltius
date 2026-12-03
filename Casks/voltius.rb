cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.90.0"
  sha256 arm:   "5aa0927bdb5ee274d5f13eff04e60d282fe52c316d21de2c72a8fd07b1423dc9",
         intel: "e9582160c64f24a0abd638cd3b0e0ad25e6ac407f1d7dfd9dfe356408d1d4da7"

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
