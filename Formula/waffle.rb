class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.1/waffle-1.4.1-darwin-arm64.tar.gz"
      sha256 "8710f170bd874296a4fed2d86bb8eaaa22a4144fd9a5f90db949ea6358d82ff4"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.1/waffle-1.4.1-darwin-amd64.tar.gz"
      sha256 "e029fb375176bda90f14e56613ff25e80bbad1254e36a47f72b1919cfb6a6e57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.1/waffle-1.4.1-linux-arm64.tar.gz"
      sha256 "f3cc2dbe39ba2b5bce3543ae1eac4cbb32ed78d6aa47d630016c782509fd8fde"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.1/waffle-1.4.1-linux-amd64.tar.gz"
      sha256 "50dca710d103f1c0bbf74ecab2c774b5fd50c34beb5e8c89e75276d921d1bb53"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
