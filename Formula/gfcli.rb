class Gfcli < Formula
  desc "CLI for searching, downloading, and installing Google Fonts"
  homepage "https://github.com/t2sever/gfcli"
  url "https://github.com/t2sever/gfcli/archive/refs/tags/v3.1.0.tar.gz"
  sha256 "a554e8fe0d585618285d69655a4a34826eaf90963b7f33b19fd7328868663b2e"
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
