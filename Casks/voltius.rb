cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.92.0"
  sha256 arm:   "c564aee3b42cfe7ffae672bdd71f7fd51ea33f048a2010c1151153b71f965843",
         intel: "dbdb1b7305b4f3bfef321feed784c9b6dc52c6af6c2e1d8c859e7121ffa94684"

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
