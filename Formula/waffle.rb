class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.5.1/waffle-1.5.1-darwin-arm64.tar.gz"
      sha256 "40d4c0416f9d3d7d4134f04811114f5d28837aeed6dcd258a1216190b1c0391f"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.5.1/waffle-1.5.1-darwin-amd64.tar.gz"
      sha256 "6733b16871294b4746cec79bf3ed14c1c02729d18036098d9d83051eb2400b12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.5.1/waffle-1.5.1-linux-arm64.tar.gz"
      sha256 "5a1be6c01a54e74490c1366bfd09c6ccd454920c68f973af9abef676622c3b8f"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.5.1/waffle-1.5.1-linux-amd64.tar.gz"
      sha256 "ad3460b32882a65c2e8d7a2bf0c9e89ce72aa3ae788244b51a6694739a256c8f"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
