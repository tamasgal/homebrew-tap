class Asciirc < Formula
  desc "Terminal Rocket.Chat client in the style of irssi"
  homepage "https://github.com/tamasgal/asciirc"
  url "https://github.com/tamasgal/asciirc/archive/refs/tags/v1.7.3.tar.gz"
  sha256 "5fb8750e1153e58c5b70dac7f660f29ae0467aafb8167947e8a0f84b24d540f6"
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
