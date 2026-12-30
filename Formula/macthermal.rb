class Macthermal < Formula
  desc "macOS temperature & fan-speed analyzer (reads the SMC via IOKit)"
  homepage "https://github.com/hesperialabs/macthermal"
  url "https://github.com/hesperialabs/macthermal/archive/refs/tags/v0.6.1.tar.gz"
  sha256 "f72fde5011b081a54391bedf77e9825038cb808f2e5ac104132d728f5c937aee"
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
