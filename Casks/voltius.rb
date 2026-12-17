cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.97.0"
  sha256 arm:   "3744a76db3c4ee3ad4d930f52f98599e5dbfcc3545b0dd4f83367a047d808d76",
         intel: "970281819b996fb25a450ef298cfe8d9da7878d61dba299f4e24d08bb8053532"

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
