cask "voltius" do
  arch arm: "aarch64", intel: "x64"

  version "0.89.0"
  sha256 arm:   "73e0916344da8997f9fd6992c2247854ad0f278609f0d2147003961f86a25ec6",
         intel: "7203cea7d40d28bd30773e0d19cdc6424a686d360d48ef7af6fa6171c52772a0"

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
