class Macthermal < Formula
  desc "macOS temperature & fan-speed analyzer (reads the SMC via IOKit)"
  homepage "https://github.com/hesperialabs/macthermal"
  url "https://github.com/hesperialabs/macthermal/archive/refs/tags/v0.6.2.tar.gz"
  sha256 "2357f2563fe6a82dd4b4384f6f8fe5a79c3b1419b643285cc8342317c87b69d9"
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
