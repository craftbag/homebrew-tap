class Craftbag < Formula
  desc "Discover and load Agent Skills for CLI and MCP hosts"
  homepage "https://github.com/craftbag/craftbag"
  version "0.9.0"
  license "Apache-2.0 OR MIT"

  on_macos do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.9.0/craftbag-aarch64-apple-darwin.tar.xz"
      sha256 "5b47cb12443f439301fe6ca6068339ed9c908e648f913970cb9eae81a3fc370a"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.9.0/craftbag-x86_64-apple-darwin.tar.xz"
      sha256 "a3406023c70fb8c457b95f07d576a0b80198c829d08e2329bed13bdbdbb28b96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.9.0/craftbag-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "286bd63b455083f558f4d98f3b5003d04da6d32e9bd68728d738d59162e0d90b"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.9.0/craftbag-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0564ae45b1cb1e6d42b64e6a7d1af9b54b0ece8fb1c9f31beaca45cdd7821c41"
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
