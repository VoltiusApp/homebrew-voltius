cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.96.1"
  sha256 arm:   "01495fcc5a7b182536d5dd735a570b87293d0104b9ddf61755b8caef036a8b9e",
         intel: "00b480470dfc45259a311a5587d27ed1465a10b5d32e1c43b0945ee0f26b5679"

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
