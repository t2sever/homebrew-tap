class Gfcli < Formula
  desc "CLI for searching, downloading, and installing Google Fonts"
  homepage "https://github.com/t2sever/gfcli"
  url "https://github.com/t2sever/gfcli/archive/refs/tags/v3.2.1.tar.gz"
  sha256 "1ae5288f73511505b94c8813d9f2b32af0d105bb670f67727fded45197d30dd4"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/gfcli"
  end

  test do
    assert_match "gfcli", shell_output("#{bin}/gfcli --help")
  end
end
