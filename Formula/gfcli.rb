class Gfcli < Formula
  desc "CLI for searching, downloading, and installing Google Fonts"
  homepage "https://github.com/t2sever/gfcli"
  url "https://github.com/t2sever/gfcli/archive/refs/tags/v3.2.0.tar.gz"
  sha256 "61994d9311d5f4bdc6aaf63fa883de7f7736720fc5301491a72230b15fe933f3"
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
