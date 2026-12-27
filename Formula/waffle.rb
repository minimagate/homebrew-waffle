class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "2.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v2.0.1/waffle-2.0.1-darwin-arm64.tar.gz"
      sha256 "2a855992a1f718146fe152bbc341574c8e5e4a80b4f8463d4c0770273dc32c2b"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v2.0.1/waffle-2.0.1-darwin-amd64.tar.gz"
      sha256 "227802c4ee726d1d40801e445cf4dc9f16e0e5f29b4a88628a03e9f707791614"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v2.0.1/waffle-2.0.1-linux-arm64.tar.gz"
      sha256 "bff0abded571b285c9b41fdeaad2a0180596e778db103b5261aff7f7c1a90cdd"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v2.0.1/waffle-2.0.1-linux-amd64.tar.gz"
      sha256 "7abacf9caec264afdd96da10cb8990494e8856eb95fc8782f6568aa39cba0ebe"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
