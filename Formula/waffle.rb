class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.0.1/waffle-1.0.1-darwin-arm64.tar.gz"
      sha256 "e984e4382341db7cd9834190316dc578ecb4971e7a928500876f6e4e56e04165"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.0.1/waffle-1.0.1-darwin-amd64.tar.gz"
      sha256 "ad7014481ecb759a1f62aaf1a6b260e900544ecb02d0c3fccd2744283b51696c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.0.1/waffle-1.0.1-linux-arm64.tar.gz"
      sha256 "7c81cf783349fc25359853946a3657a20fb9f7c171692cf8acae02d2bc1d713e"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.0.1/waffle-1.0.1-linux-amd64.tar.gz"
      sha256 "ba632116325fb0f2c1b79aabab4e22ccdc6cc7cea251b9f6345302b3c3497fab"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
