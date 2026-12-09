class Asciirc < Formula
  desc "Terminal Rocket.Chat client in the style of irssi"
  homepage "https://github.com/tamasgal/asciirc"
  url "https://github.com/tamasgal/asciirc/archive/refs/tags/v.tar.gz"
  sha256 "a4b1d8f8fbf5bef3c79987d895ec75727e4a2c9afcc30b26816106a64b37ee80"
  license "MIT"

  depends_on "pkgconf" => :build
  depends_on "openssl@4"

  def install
    system "make", "PREFIX=#{prefix}", "install"
  end

  test do
    assert_match "asciirc #{version}", shell_output("#{bin}/asciirc -v")
  end
end
