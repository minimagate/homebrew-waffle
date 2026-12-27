class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.1/waffle-1.2.1-darwin-arm64.tar.gz"
      sha256 "1a43cf239b4ea99505dcff0845bdf827be83bf2ebd423348e1a1c1e670f46a40"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.1/waffle-1.2.1-darwin-amd64.tar.gz"
      sha256 "f642fa62ee0577d3814f82661fcbbe30ccb5fdb3407e64b3f846cf39be08936d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.1/waffle-1.2.1-linux-arm64.tar.gz"
      sha256 "0bfee2130786278be6552a88461bdc92f90b0cc17b374cd0b629818368ec0fc2"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.2.1/waffle-1.2.1-linux-amd64.tar.gz"
      sha256 "7d6c1fd5cb7f576c1d49658e37ca8eed59f23212aef84d68bf1dc4da6f175305"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
