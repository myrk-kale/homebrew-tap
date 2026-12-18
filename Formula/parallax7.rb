class Parallax7 < Formula
  desc "Local inference gateway for AI coding tools with WebAssembly extensions"
  homepage "https://github.com/myrk-kale/parallax7"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.4.0/parallax7-v0.4.0-darwin-arm64.zip"
      sha256 "b76de9e1b8a1d3c2423d975f7c30ed1362f172de27476866fabc8c13fcdce341"
    end
    on_intel do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.4.0/parallax7-v0.4.0-darwin-amd64.zip"
      sha256 "8e79294bd4fb8c954f34c9370e5254ae2e402b16c1c9ed3469a68e7c9eea4f41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.4.0/parallax7-v0.4.0-linux-arm64.zip"
      sha256 "c50b809ec8649e1765a56d9eb623226309330fa5a0d47641910872d2fd71ac1c"
    end
    on_intel do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.4.0/parallax7-v0.4.0-linux-amd64.zip"
      sha256 "55f1ae0c6db83fc937bb6e8bc9147b05ed9f274ec736b0abb7a2483a7255f7b7"
    end
  end

  def install
    bin.install "parallax7"
  end

  test do
    assert_match "watch", shell_output("#{bin}/parallax7 server logs --help 2>&1")
  end
end
