class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v2.0.0/waffle-2.0.0-darwin-arm64.tar.gz"
      sha256 "8c88240feafd53c6845c05ea7bdb186c913a98face9883270e226e654d7557cb"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v2.0.0/waffle-2.0.0-darwin-amd64.tar.gz"
      sha256 "8ff463939a5a29e7bae5ce774ecd0c40b543ac4352347de8b8cd760d5df5f0ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v2.0.0/waffle-2.0.0-linux-arm64.tar.gz"
      sha256 "f50d8f68109f596c43451338972ebd816f57a8a535b03318634d00ec8bbe44d4"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v2.0.0/waffle-2.0.0-linux-amd64.tar.gz"
      sha256 "509c1da7276ef518ec3dc58dea9d49554b42ed979cd16555e290f103ce39bec1"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
