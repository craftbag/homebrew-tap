class Craftbag < Formula
  desc "Discover and load Agent Skills for CLI and MCP hosts"
  homepage "https://github.com/craftbag/craftbag"
  version "0.10.0"
  license "Apache-2.0 OR MIT"

  on_macos do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.10.0/craftbag-aarch64-apple-darwin.tar.xz"
      sha256 "f5c888e56c570feb56c7266534ea837919c76afa740f19c215ff3262b9c68d85"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.10.0/craftbag-x86_64-apple-darwin.tar.xz"
      sha256 "0d835de105e8796e9ff07688a4089fe05b02152453fffdd0d30f4cfaa7fec9c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.10.0/craftbag-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "dab74fbcd6c9296f49e19b9352ad4086320e3007066ba3b40c0294440210ad08"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.10.0/craftbag-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ed8aa927e7a1c0d1976cce3502842dfb28f510506aabbaae0c6ba99a5b076a10"
    end
  end

  def install
    bin.install "craftbag"
    bin.install "craftbag-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/craftbag --version")
    assert_match version.to_s, shell_output("#{bin}/craftbag-mcp --version")
  end
end
