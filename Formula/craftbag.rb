class Craftbag < Formula
  desc "Discover and load Agent Skills for CLI and MCP hosts"
  homepage "https://github.com/craftbag/craftbag"
  version "0.8.0"
  license "Apache-2.0 OR MIT"

  on_macos do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.8.0/craftbag-aarch64-apple-darwin.tar.xz"
      sha256 "16f0fa7f52a2cdb2d9280243e58b0c93bf36ee3706506a1c45107012647733b8"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.8.0/craftbag-x86_64-apple-darwin.tar.xz"
      sha256 "7c3dbafb7ed0d4db8167a20bcae6b19a088adca442c20f3749b2028cfd8de932"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.8.0/craftbag-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "035a1adadba0e88934205c1d78c6b070c7d13fb4368b29b3e662e4ca8cbeee71"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.8.0/craftbag-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a5bdbb9b9408a35e9eff0888bb5fb4a49d688b12ffcadfb5f4e65a21a243475c"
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
