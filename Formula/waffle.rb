class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.4.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.5/waffle-1.4.5-darwin-arm64.tar.gz"
      sha256 "62eb804ae4937b4e8150bd15e94723d08615d9aa7dfbdb967219014e64ccccdd"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.5/waffle-1.4.5-darwin-amd64.tar.gz"
      sha256 "58493dee807ac0a0743c93b3967d69d1f45d2d82bc0e9b20c4d571de546edbb9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.5/waffle-1.4.5-linux-arm64.tar.gz"
      sha256 "f9e553ab3da2bc2f58e8f83bd695df77d87c1c16876bce638960ec6079a98b4a"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.5/waffle-1.4.5-linux-amd64.tar.gz"
      sha256 "c8425b183fb40c11b8a00b664a75f4e5ed7f7db7ed654dac320a0b4385411baf"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
