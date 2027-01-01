class Dracua < Formula
  desc "Background-first desktop and browser control driver CLI and MCP server"
  homepage "https://georgesamuelson.github.io/dracua/"
  url "https://github.com/georgesamuelson/dracua/releases/download/v0.1.3/dracua-v0.1.3-macos-arm64.tar.gz"
  version "0.1.3"
  sha256 "9f0b217c4504f3902cee844c2b796cefa787ece69a35b1b05d3612e0e9b63115"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "dracua"
  end

  test do
    assert_match "0.1.3", shell_output("#{bin}/dracua --version")
  end
end
