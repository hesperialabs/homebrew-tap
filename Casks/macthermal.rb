cask "macthermal" do
  version "0.6.2"
  sha256 "4487b701dc740b570e1b0f220310ee3fdff8dc094bd99fbea99a102dff76a1ee"

  url "https://github.com/hesperialabs/homebrew-tap/releases/download/macthermal-v#{version}/macthermal-app-v#{version}.zip"
  name "MacThermal"
  desc "Monitor Mac temperatures and fan speeds in the menu bar"
  homepage "https://github.com/hesperialabs/homebrew-tap#macthermal-app"

  livecheck do
    url "https://github.com/hesperialabs/homebrew-tap.git"
    regex(/^macthermal-v(\d+\.\d+\.\d+)$/i)
    strategy :git
  end

  depends_on macos: :ventura

  app "MacThermal.app"

  caveats "MacThermal.app is ad-hoc signed and has not been notarized by Apple."
end
