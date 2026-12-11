class Craftbag < Formula
  desc "Discover and load Agent Skills for CLI and MCP hosts"
  homepage "https://github.com/craftbag/craftbag"
  version "0.4.0"
  license "Apache-2.0 OR MIT"

  on_macos do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.4.0/craftbag-aarch64-apple-darwin.tar.xz"
      sha256 "99aec12716233d4dd7caf1326be01469025cdc2358e49c5467beedf03d74423a"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.4.0/craftbag-x86_64-apple-darwin.tar.xz"
      sha256 "2ba89c7bf9170637166197dcf2deaff27e04cf792d3a132fd5358377e93318b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.4.0/craftbag-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9601605215dbee3889d978045e654de8d283deb32e36a262e4bfde7ca440ee8a"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.4.0/craftbag-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "aa3507b8b04f8fb7411e5f51760586d9e93345c6599fb7d7655c530b2b9d1ec2"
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
