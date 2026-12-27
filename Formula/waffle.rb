class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.0/waffle-1.4.0-darwin-arm64.tar.gz"
      sha256 "97f76b7a0a7d3dbdb257b06b55d12b8a9a6340e0f5e4b2d74b2c595b90646d9c"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.0/waffle-1.4.0-darwin-amd64.tar.gz"
      sha256 "3ca54593dc30fd966718afd7079ce21d2345263ea3845952e568c485263e6f1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.0/waffle-1.4.0-linux-arm64.tar.gz"
      sha256 "98347e61490b73d66db938534a8c1144f54d506eccc6f62ac4f405116383992d"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.0/waffle-1.4.0-linux-amd64.tar.gz"
      sha256 "502e2a8bb7af301af3a6a89ad5e6fe4beec02c8af24a1b138737c54e5aa0269f"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
