cask "macthermal" do
  version "0.6.0"
  sha256 "865079b971750ddd95ab20fab7dee6b3114267cb4bfde63fec6bd35f752bd655"

  url "https://github.com/hesperialabs/macthermal/releases/download/v#{version}/macthermal-app-v#{version}.zip"
  name "macthermal"
  desc "Menu-bar macOS temperature & fan-speed monitor"
  homepage "https://github.com/hesperialabs/macthermal"

  depends_on macos: :ventura   # minimum macOS 13 (matches Info.plist LSMinimumSystemVersion)

  app "MacThermal.app"

  caveats "MacThermal.app is ad-hoc signed and has not been notarized by Apple."
end
