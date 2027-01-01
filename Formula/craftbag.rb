class Craftbag < Formula
  desc "Discover and load Agent Skills for CLI and MCP hosts"
  homepage "https://github.com/craftbag/craftbag"
  version "0.10.1"
  license "Apache-2.0 OR MIT"

  on_macos do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.10.1/craftbag-aarch64-apple-darwin.tar.xz"
      sha256 "ed009d5a7b67717aaa252c8734d240ba615163dfafa3f48d9957c31de7515747"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.10.1/craftbag-x86_64-apple-darwin.tar.xz"
      sha256 "f15ce33f1e69b0a639f45941c94ff7fb07e282dc2ad350918d5564e008703e4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftbag/craftbag/releases/download/v0.10.1/craftbag-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "19bd456eb65aef48e671dbfaf806a010831df767a9ea35547f9b358d8702fe9f"
    end
    on_intel do
      url "https://github.com/craftbag/craftbag/releases/download/v0.10.1/craftbag-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b85cd367c8b4d669f12a2d0ce23fa5395cdcce791f6ebc22ebfa4ad4c58c2446"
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
