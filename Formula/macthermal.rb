class Macthermal < Formula
  desc "Read Mac temperatures and fan speeds from the terminal"
  homepage "https://github.com/hesperialabs/homebrew-tap#macthermal-cli"
  url "https://github.com/hesperialabs/homebrew-tap/releases/download/macthermal-v0.6.2/macthermal-cli-v0.6.2.tar.gz"
  version "0.6.2"
  sha256 "df2655a8de9608b60f639a33aaef475dbaa9515aa3a6d3a2baf744adeb7b9451"
  license "MIT"

  livecheck do
    url "https://github.com/hesperialabs/homebrew-tap.git"
    regex(/^macthermal-v(\d+\.\d+\.\d+)$/i)
    strategy :git
  end

  depends_on macos: :ventura

  def install
    bin.install "macthermal"
    prefix.install "LICENSE"
  end

  test do
    assert_match "macthermal", shell_output("#{bin}/macthermal --help")
  end
end
