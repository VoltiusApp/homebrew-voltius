cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.94.1"
  sha256 arm:   "6e4d416d938526e29f0ea4f606a45c540b9bc5bc73f0370356fa675a8aff0f14",
         intel: "b02d9900a6d52ea4b738cf2b16ddef775308d01de23e04e335a5c18e417a4415"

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
