cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.98.0"
  sha256 arm:   "0666dc894e9441d15d17b03634793c69fea3d03764282f4e55845aa42a29c786",
         intel: "b5b018e30b8cfbcd103c40c0767e4573caba462c21689c4392fcce210ad532dc"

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
