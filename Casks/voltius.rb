cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.94.0"
  sha256 arm:   "303c50144da92d192f311dc1366c9261206b46466b3198c5c13aee54fba4a92a",
         intel: "e7fe02e3602089ec5de487cadd9c6c2a0d8364e94c4bda8dddbf414243fce930"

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
