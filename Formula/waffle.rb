class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.3.0/waffle-1.3.0-darwin-arm64.tar.gz"
      sha256 "c4e13324c93ae7a2bc3c7c63c3b1c8e27ccefb97c63d4fcfbcabff083c7f5aad"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.3.0/waffle-1.3.0-darwin-amd64.tar.gz"
      sha256 "f62b2e28832c152ce46cda2bef9bc6a3077fc3a4597364afa6a6e6a54beb0f45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.3.0/waffle-1.3.0-linux-arm64.tar.gz"
      sha256 "bb7af6b587a52448cf1ac8430c243e32fc14ddeb5aff64186d9fca2c710a6add"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.3.0/waffle-1.3.0-linux-amd64.tar.gz"
      sha256 "bb0652ed29a7b06adb4d855ccef6528a01ae8b8d9706d52f822fd9ff68cb95c1"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
