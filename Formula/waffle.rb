class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.3/waffle-1.4.3-darwin-arm64.tar.gz"
      sha256 "e75590d28520f39a9eacc73799a47308d70d35fe7e648782ba11c8af3916c31a"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.3/waffle-1.4.3-darwin-amd64.tar.gz"
      sha256 "4b83157a3d8a434aaa8647df0f35e4fc9ac3fbc76f7958becaa8b268148066ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.3/waffle-1.4.3-linux-arm64.tar.gz"
      sha256 "a57546df0c6f538b670139ea089185ac5369c157f14d10ff3e6c50a28659dc85"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.3/waffle-1.4.3-linux-amd64.tar.gz"
      sha256 "a943e7a514668c3896769cd484c338a087dce4e8b4ae32872286e8f2062693f4"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
