class Gfcli < Formula
  desc "CLI for searching, downloading, and installing Google Fonts"
  homepage "https://github.com/t2sever/gfcli"
  url "https://github.com/t2sever/gfcli/archive/refs/tags/v3.2.2.tar.gz"
  sha256 "6ab33f700ffcd5079f8b85ede90565416a3e5f980cf93fbce1a7f1aef3bd24e3"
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
