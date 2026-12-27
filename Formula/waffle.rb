class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.0/waffle-1.2.0-darwin-arm64.tar.gz"
      sha256 "d8c5a33c0c144d50b57f592dff16e2e762ecca8c3d28d97dcdcb21fdcdfd2039"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.0/waffle-1.2.0-darwin-amd64.tar.gz"
      sha256 "b06b28675a7d2f52b4dcd8c82aa7fd3f869333a929ec9545b2b201c16cfcf663"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.0/waffle-1.2.0-linux-arm64.tar.gz"
      sha256 "38aa8b0e058a2caf374d3aac5e04f6774f9ea5839982ab43592d735cd43586a5"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.0/waffle-1.2.0-linux-amd64.tar.gz"
      sha256 "4546a59210dff860789b2fa0bfa4dce057cfe82c3118f6e6fce4ad565b135435"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
