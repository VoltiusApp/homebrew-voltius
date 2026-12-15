cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.95.0"
  sha256 arm:   "14edb982516c838ed107c014ff5c4cd494ac47d113b00808a5e74905952c5e00",
         intel: "6f25f41a6f79d7181c76ff005681aa9aed4e9b6c2fa0b974bb8ded841d5a09f4"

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
