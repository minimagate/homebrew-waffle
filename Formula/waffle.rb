class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.2/waffle-1.2.2-darwin-arm64.tar.gz"
      sha256 "996ee0710354ac0ab95933d3afcb641a438062942e55ffd0bfe75da3468ae5a5"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.2/waffle-1.2.2-darwin-amd64.tar.gz"
      sha256 "7592668f0cb191916eb8af8ef1be6e14405b15ba334ff516aa675b8330098902"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.2/waffle-1.2.2-linux-arm64.tar.gz"
      sha256 "9dd00e9dcf8171a8d83a471a5cda80f06c78f2a221a1b379d2234d820fb1bc83"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.2/waffle-1.2.2-linux-amd64.tar.gz"
      sha256 "09d73363fee26821184a9960590e31fca290ef677eec21534b79f390196a0fa3"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
