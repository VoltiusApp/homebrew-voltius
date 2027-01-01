cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.102.0"
  sha256 arm:   "2f0fd156b6233aaa2de17bd328c5194699201fd3f21a78ce819932e9439bfe6a",
         intel: "c97ba2529b9d14cd6586e79dc36b758a0d7fbd59f3f7a7c85b8eac7e418f58c4"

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
