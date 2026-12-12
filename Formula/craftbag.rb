class Craftbag < Formula
  desc "Discover and load Agent Skills for CLI and MCP hosts"
  homepage "https://github.com/craftbag/craftbag"
  version "0.6.0"
  license "Apache-2.0 OR MIT"

  on_macos do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.6.0/craftbag-aarch64-apple-darwin.tar.xz"
      sha256 "79e4a774a7e93af3a1a862a3d1fd3ee6c89f3916f74a99efe18884edb6f1a656"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.6.0/craftbag-x86_64-apple-darwin.tar.xz"
      sha256 "3e5400940c712d06dcd2746c2f99526c0a11f965b111c95d4d55576a391c9df0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.6.0/craftbag-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5341ecacdd5da44481db14aa2afded0cc65f78fdcdc60b4b2e0735d98e104e38"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.6.0/craftbag-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8e892fc14f5183f3d8066d10ff6628ff5c15b07931ca18890c1abd80debe9bd8"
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
