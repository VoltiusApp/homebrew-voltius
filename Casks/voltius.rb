cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.93.0"
  sha256 arm:   "75098914401b73885fd255665fbd1cc9e535db34988a917279cc5e1239a887fd",
         intel: "8032a083a3080da73a2e4a49b2180e33192b6456bc75072066ce881d066bc148"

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
