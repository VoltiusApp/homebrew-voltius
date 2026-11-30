cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.88.5"
  sha256 arm:   "13725377b30a75587b12d58ea30a94b0b711d35af69330b5b433e4e2a074cb84",
         intel: "059ee42ea5d17bea8ed1dabc3ea130d0200d66146edfb0a7ec4f0a6ec02418c0"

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
