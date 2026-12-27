class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.1.0/waffle-1.1.0-darwin-arm64.tar.gz"
      sha256 "337f3279a1fe053beb2026f5014457f13c152e3a5afe205a35091b17f4162242"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.1.0/waffle-1.1.0-darwin-amd64.tar.gz"
      sha256 "652f133c20a3f80a38803529eede6e5f7daa55a005da82f1c8bde5966104025a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.1.0/waffle-1.1.0-linux-arm64.tar.gz"
      sha256 "5777020fe06d984dab476dd642f1ec51fed3d6c44fbd8ac67b392c5defac6247"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.1.0/waffle-1.1.0-linux-amd64.tar.gz"
      sha256 "38011edd03eef219004042fac267fdad51f3f2adf75ea780d720017ccdcaad67"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
