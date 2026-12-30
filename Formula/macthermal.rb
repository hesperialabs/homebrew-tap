class Macthermal < Formula
  desc "macOS temperature & fan-speed analyzer (reads the SMC via IOKit)"
  homepage "https://github.com/hesperialabs/macthermal"
  url "https://github.com/hesperialabs/macthermal/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "de40995278db649a07f0d9045bcc8777b1a9915bb5d8d846076a1023acb23914"
  license "MIT"
  head "https://github.com/hesperialabs/macthermal.git", branch: "main"

  depends_on :macos

  def install
    system "make", "build"
    bin.install "macthermal"
  end

  test do
    assert_match "macthermal", shell_output("#{bin}/macthermal --help")
  end
end
