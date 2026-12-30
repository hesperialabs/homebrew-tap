cask "macthermal" do
  version "0.6.2"
  sha256 "4487b701dc740b570e1b0f220310ee3fdff8dc094bd99fbea99a102dff76a1ee"

  url "https://github.com/hesperialabs/macthermal/releases/download/v#{version}/macthermal-app-v#{version}.zip"
  name "macthermal"
  desc "Menu-bar macOS temperature & fan-speed monitor"
  homepage "https://github.com/hesperialabs/macthermal"

  depends_on macos: :ventura   # minimum macOS 13 (matches Info.plist LSMinimumSystemVersion)

  app "MacThermal.app"

  caveats "MacThermal.app is ad-hoc signed and has not been notarized by Apple."
end
