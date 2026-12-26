class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.0.0/waffle-1.0.0-darwin-arm64.tar.gz"
      sha256 "a0bdebc6d51d90747d397e4782664c504653091ef5f243efa315688034325a36"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.0.0/waffle-1.0.0-darwin-amd64.tar.gz"
      sha256 "74426e196b1e3a0b2ae31ae7a7eb760996c566a8b2a53cd93b1f9ce22ecc1341"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.0.0/waffle-1.0.0-linux-arm64.tar.gz"
      sha256 "20fc6d9f51098afdf0cab939fbb2e37650fbf327e74514a8f17c7d2cceadb7b5"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.0.0/waffle-1.0.0-linux-amd64.tar.gz"
      sha256 "8ccfe0d7570809e24e5a906c5f90fc7d1f30b36ab22c403fe6903afaf60b1f31"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
