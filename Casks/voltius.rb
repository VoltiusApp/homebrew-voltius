cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.99.0"
  sha256 arm:   "bcb8900d6c1cce9f5ee134654692caf70c54115e1404a6503f0cfa79b297e739",
         intel: "cfce57b6fcba0e86e96c52970e7596a03945c5b888915858772f8a4447cd82be"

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
