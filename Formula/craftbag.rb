class Craftbag < Formula
  desc "Discover and load Agent Skills for CLI and MCP hosts"
  homepage "https://github.com/craftbag/craftbag"
  version "0.7.0"
  license "Apache-2.0 OR MIT"

  on_macos do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.7.0/craftbag-aarch64-apple-darwin.tar.xz"
      sha256 "103290ab050840d02a09c0d733d96529feabcf2b4d6a292959ba95c72c54a3f3"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.7.0/craftbag-x86_64-apple-darwin.tar.xz"
      sha256 "8f8991a0a0b65dab63eb160754fe9f76cf9d26ffa8de80d7ea2a09199feb1729"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.7.0/craftbag-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ed8a8b273b9c1d63a45f266f69c01d04a5372bec4dfc1381a0791a37588383bd"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.7.0/craftbag-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "81269e9fcedd8d1aad5ff910822ac7d61f2fded788ab74103696481d0f6b5ab3"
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
