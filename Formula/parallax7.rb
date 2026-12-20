class Parallax7 < Formula
  desc "Local inference gateway for AI coding tools with WebAssembly extensions"
  homepage "https://github.com/myrk-kale/parallax7"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.8.0/parallax7-v0.8.0-darwin-arm64.zip"
      sha256 "f0a5bebee4db20a708fe28672ea48c190187ebaf2eadfe97eec1ec86e1983b3a"
    end
    on_intel do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.8.0/parallax7-v0.8.0-darwin-amd64.zip"
      sha256 "ad34cf63d799a5744d3648edc17ebddb30ccf5a3c4b592a47914b5345e564b0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.8.0/parallax7-v0.8.0-linux-arm64.zip"
      sha256 "45ed22d43d56100932c3e7e1bd5a9111a81e044c85e5ff9b48dab19fd8218e1c"
    end
    on_intel do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.8.0/parallax7-v0.8.0-linux-amd64.zip"
      sha256 "3f4be073ae839e32386f237d21a1b32db4a267d90bb0b65b1dc1dc84a74d8c4e"
    end
  end

  def install
    bin.install "parallax7"
  end

  test do
    assert_match "watch", shell_output("#{bin}/parallax7 server logs --help 2>&1")
  end
end
