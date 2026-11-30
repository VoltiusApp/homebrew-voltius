cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.88.4"
  sha256 arm:   "c88e9371931e8686230656b3d85eacc60286e01b83cdde34cc91679b5a2921ba",
         intel: "a2f6419e54590247e2b58b522b1efd63ff5ad5701e1f3c51ecbf1f3ac1bfd90f"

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
