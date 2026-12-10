class Craftbag < Formula
  desc "Discover and load Agent Skills for CLI and MCP hosts"
  homepage "https://github.com/craftbag/craftbag"
  version "0.3.6"
  license "Apache-2.0 OR MIT"

  on_macos do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.3.6/craftbag-aarch64-apple-darwin.tar.xz"
      sha256 "4c3dbb69b16962c4609f8e5f3ca902821ece108d0ec680355862cd4125498d80"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.3.6/craftbag-x86_64-apple-darwin.tar.xz"
      sha256 "3bbcf89145875a40732bc82ffd413d1b4876835ff5ec4fd42e3085f71516b5c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.3.6/craftbag-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "83f364d5eb923cb75990d937d5a5bcfef41725d8a685ec01aec89e55c9b75307"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.3.6/craftbag-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5a0b72e4cc78d4fdf7b1b873f53346514cf3d12607036b500953df068007e573"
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
