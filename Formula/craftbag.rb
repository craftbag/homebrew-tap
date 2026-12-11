class Craftbag < Formula
  desc "Discover and load Agent Skills for CLI and MCP hosts"
  homepage "https://github.com/craftbag/craftbag"
  version "0.5.0"
  license "Apache-2.0 OR MIT"

  on_macos do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.5.0/craftbag-aarch64-apple-darwin.tar.xz"
      sha256 "c65167ba3c8bf04878af3d71c472881cbe8f242a148f7f6433c2bf5ed3039484"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.5.0/craftbag-x86_64-apple-darwin.tar.xz"
      sha256 "b2f4136efdcb0ed93a31f7ccfe7a50da5e1cd9673fb2e74e7f19932f922eb2fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.5.0/craftbag-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "130f6c7ad3daf1cefdbd215ff5d81a9cb68fd10ab11148920fe31cae277720dd"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.5.0/craftbag-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c148e23e53eb905ccfcf1698e45eb653d89a6283379b255ccb9edcb4a781d1b0"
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
