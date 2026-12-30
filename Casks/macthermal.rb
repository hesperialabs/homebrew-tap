cask "macthermal" do
  version "0.6.1"
  sha256 "4afc122fc3df6aef8460b5a6a04488fbfc4997f170c9082ea73bbf75fd18e229"

  url "https://github.com/hesperialabs/macthermal/releases/download/v#{version}/macthermal-app-v#{version}.zip"
  name "macthermal"
  desc "Menu-bar macOS temperature & fan-speed monitor"
  homepage "https://github.com/hesperialabs/macthermal"

  depends_on macos: :ventura   # minimum macOS 13 (matches Info.plist LSMinimumSystemVersion)

  app "MacThermal.app"

  caveats "MacThermal.app is ad-hoc signed and has not been notarized by Apple."
end
