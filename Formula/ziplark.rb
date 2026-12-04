class Ziplark < Formula
  desc "Free, fast, cross-platform archive tool and MCP server (CLI + MCP)"
  homepage "https://ziplark.com"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhitongblog/ziplark/releases/download/v#{version}/ziplark-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2ec5a844d15059d8513d2f97b03c9f5bb55ace5799c0eceac99a3322d23cc3da"
    else
      url "https://github.com/zhitongblog/ziplark/releases/download/v#{version}/ziplark-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "a621907eb66f6c773985c446832ad2f9240468a1d2575f4cdb2ed2727f47dc7d"
    end
  end

  on_linux do
    url "https://github.com/zhitongblog/ziplark/releases/download/v#{version}/ziplark-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a770349d6310b52b3807006b4143bb93c3048ca2177fa18c82be4862e67b51b0"
  end

  def install
    bin.install "ziplark"
    bin.install "ziplark-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ziplark --version")
  end
end
