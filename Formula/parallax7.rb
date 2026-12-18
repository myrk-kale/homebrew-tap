class Parallax7 < Formula
  desc "Local inference gateway for AI coding tools with WebAssembly extensions"
  homepage "https://github.com/myrk-kale/parallax7"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.7.0/parallax7-v0.7.0-darwin-arm64.zip"
      sha256 "0f3d7fcbdd4363005a0c65ccf3dbf1958481384b207f9719aabcc2289ee1748c"
    end
    on_intel do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.7.0/parallax7-v0.7.0-darwin-amd64.zip"
      sha256 "d603417fdbf3133512734bce80f1ac4e565b2793853d9e985e75c09692257494"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.7.0/parallax7-v0.7.0-linux-arm64.zip"
      sha256 "572a5befc244d85878fd8dfdd1900ba5ddf555b67ca5b3961b874f053d488d2f"
    end
    on_intel do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.7.0/parallax7-v0.7.0-linux-amd64.zip"
      sha256 "a528c3dc18a40d4aced81e6e4f466fbe80c8d17e1a3d4139976479a4d218356a"
    end
  end

  def install
    bin.install "parallax7"
  end

  test do
    assert_match "watch", shell_output("#{bin}/parallax7 server logs --help 2>&1")
  end
end
