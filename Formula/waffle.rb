class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.5.0/waffle-1.5.0-darwin-arm64.tar.gz"
      sha256 "c514a71fc13800e3ef66495a184cf343ee6ba79b5f28d7ded23e70dda913aee1"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.5.0/waffle-1.5.0-darwin-amd64.tar.gz"
      sha256 "1ae46166ef7b7792a7691ec89e80e77cc0ce89dbc92c710bc88ffc1247348957"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.5.0/waffle-1.5.0-linux-arm64.tar.gz"
      sha256 "c005996255f5e31408bd74ee518501a98198eb5d61262db57171bcad72f2c2d6"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.5.0/waffle-1.5.0-linux-amd64.tar.gz"
      sha256 "42e0af1d2c3b2138d627c6d79348f63993e019765d01ddac62d4478147204cd9"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
