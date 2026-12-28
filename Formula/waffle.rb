class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v2.1.0/waffle-2.1.0-darwin-arm64.tar.gz"
      sha256 "225d2c1f94040270355742f0a39cb6692cf7ed46bcec46cefb0b63c2fc3923f5"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v2.1.0/waffle-2.1.0-darwin-amd64.tar.gz"
      sha256 "f4ec24249e4c13a151368042da7ca9c66547a4744c7d7f45dd3f932bfdeb5235"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v2.1.0/waffle-2.1.0-linux-arm64.tar.gz"
      sha256 "ee8e24f3d5e56ce380b9f8bf5afd44b14bf2af1cda4faeae0443e2d92df86656"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v2.1.0/waffle-2.1.0-linux-amd64.tar.gz"
      sha256 "d1d0113ec8a89cd76f793c792a90f8ad049f0fd3212fc37c73e85c806d36aca1"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
