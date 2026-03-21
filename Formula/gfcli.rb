class Gfcli < Formula
  desc "CLI for searching, downloading, and installing Google Fonts"
  homepage "https://github.com/t2sever/gfcli"
  url "https://github.com/t2sever/gfcli/archive/refs/tags/v3.1.1.tar.gz"
  sha256 "8bac69a1ff7807fa7596e6837abbaea7bb75f924b543b0ed4115e3b36b21260a"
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
