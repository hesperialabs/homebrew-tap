cask "macthermal" do
  version "0.6.3"
  sha256 "cbf872578c086aab0492412d32ddbe985efdab42fe3f6feec926502eef91aa95"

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
