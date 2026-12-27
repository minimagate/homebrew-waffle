class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.2/waffle-1.4.2-darwin-arm64.tar.gz"
      sha256 "86b463f392be01f6984fc6c4750e08ff978677b945496f36db11f59337299737"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.2/waffle-1.4.2-darwin-amd64.tar.gz"
      sha256 "b76841a0b90ab480de0cbebe510ca33d90b6f383c46e8b41f2f287584ba634ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.2/waffle-1.4.2-linux-arm64.tar.gz"
      sha256 "9aa8fb6e87f863f35b8d366b8d30ea524373386824a2955d8b540348ac6b777d"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.2/waffle-1.4.2-linux-amd64.tar.gz"
      sha256 "94f9259d390f8fc2510b912458fd1a8e162a7cef3cf3cc4eabd46e7038c1c243"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
