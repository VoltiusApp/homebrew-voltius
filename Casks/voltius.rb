cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.88.3"
  sha256 arm:   "58caabd1380d921392a5a8c4b92edd42f1d242df611badb8b578641cbb239672",
         intel: "d912313e03ee545adbfbec37c8052a55b77fde20978dabccc526d1a9605a5964"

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
