class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.3/waffle-1.2.3-darwin-arm64.tar.gz"
      sha256 "8169d5f47ddf3cf4ac6a872c29be05a8ee68f510aa4a98f3acd63592f6bb64e1"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.3/waffle-1.2.3-darwin-amd64.tar.gz"
      sha256 "01d2c59330d68a6773b89e6c62f8c84ec5aa0a2da02f47d170c71a274409fc1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.3/waffle-1.2.3-linux-arm64.tar.gz"
      sha256 "d1e54931ca08d75b6f07396bf94d299d56ed53c7de1b35b027e885ced632279f"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.3/waffle-1.2.3-linux-amd64.tar.gz"
      sha256 "6abf6bead135bd267930f275f94d2242f568815683d9d9a8fa17c4c0e3375c5e"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
