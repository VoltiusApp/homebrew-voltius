cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.94.2"
  sha256 arm:   "7a2f099029129c06a5ddf19384c0103a989c5a3d170b53a685f6cbf9dcead42a",
         intel: "a2cd75842585fb76c8ce92f0f523875c130b441affd7d856ebd383c65f861c46"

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
