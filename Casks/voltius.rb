cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.91.1"
  sha256 arm:   "1ab5297a5f8d3d4d3387bf896d5a771658058c15202035a44fbfb44daf5ed281",
         intel: "90f40e1a22b2fd1918e4e66ef7e8b533694a414b876c8e74b109c6aa14797a44"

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
