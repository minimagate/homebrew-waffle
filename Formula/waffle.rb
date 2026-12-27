class Waffle < Formula
  desc "Lean coding agent for the terminal"
  homepage "https://github.com/minimagate/waffle"
  version "1.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.4/waffle-1.4.4-darwin-arm64.tar.gz"
      sha256 "b4764d5d0cfe15fabf5e34358e49c2064f762150aef7de523e5d19a2a127ac94"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.4/waffle-1.4.4-darwin-amd64.tar.gz"
      sha256 "c56ab84148ea2351ba425c20dd971105aca1ab617148a2a5bfc0da3a444155fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.4/waffle-1.4.4-linux-arm64.tar.gz"
      sha256 "cfe8f8af1719e8549ca5d4d52ac77535bd93979c4d4102c0a772658aa6b649f2"
    end
    on_intel do
      url "https://github.com/minimagate/waffle/releases/download/v1.4.4/waffle-1.4.4-linux-amd64.tar.gz"
      sha256 "fd0db59e0bde9beba0609e27d5ec694390af7379943eb5be082aa58e546b918b"
    end
  end

  def install
    bin.install "waffle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waffle -version")
  end
end
