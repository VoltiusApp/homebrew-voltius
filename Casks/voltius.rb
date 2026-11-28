cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.88.1"
  sha256 arm:   "dfb7ad977c0d62f99d14a9faec0f8ef160c90e9ec74a1fd47b68ee3ec0c51b8c",
         intel: "6a552a1d78745906e72dfceb475bd9d9a37b9220940b8cd1b3225fb5d2acaf41"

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
