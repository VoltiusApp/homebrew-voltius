cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.93.1"
  sha256 arm:   "fbe828111c79ac23551dd4c1e107e589b8e0b3c8fbd179e862c8ecfe8df39af1",
         intel: "e39ac9e644f65edb15e81e157865847eb33392cb36d977b20b445a1bfa7c0ce6"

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
