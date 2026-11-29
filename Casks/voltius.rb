cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.88.2"
  sha256 arm:   "6b337fed6be3515beb1f98e06a910f33d5d9cf90b893e5d7573a8a84de20a564",
         intel: "79579096e587e9d7e78fe4dd7cc221c2617873852f1c9eda1cadbcef640eaf12"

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
