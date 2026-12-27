class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "2.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v2.0.2/waffle-2.0.2-darwin-arm64.tar.gz"
      sha256 "3cc58d5d3a0e1790532f420d5b938b0c9b13e8389eec28f7dfd734598118e90e"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v2.0.2/waffle-2.0.2-darwin-amd64.tar.gz"
      sha256 "901b589f6c8738b30ba7b83d0971ed476220424dc301b4dac0229ab3cbe63855"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v2.0.2/waffle-2.0.2-linux-arm64.tar.gz"
      sha256 "d36121939d2d1925725323a780a70079b5c217c30ad12a4f4cb62b7c6037b57c"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v2.0.2/waffle-2.0.2-linux-amd64.tar.gz"
      sha256 "e0d76bdc62876618239a672b6c2c5394699985c9886d498b0ca4a5c91b95d574"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
