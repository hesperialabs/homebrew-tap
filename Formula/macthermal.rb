class Macthermal < Formula
  desc "Read Mac temperatures and fan speeds from the terminal"
  homepage "https://github.com/hesperialabs/homebrew-tap#macthermal-cli"
  url "https://github.com/hesperialabs/homebrew-tap/releases/download/macthermal-v0.6.3/macthermal-cli-v0.6.3.tar.gz"
  version "0.6.3"
  sha256 "9de8ee1ff08b5c0c79b52c7bde39bbecb77845a808858191643a65bd56953596"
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
