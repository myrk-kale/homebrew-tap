class Parallax7 < Formula
  desc "Local inference gateway for AI coding tools with WebAssembly extensions"
  homepage "https://github.com/myrk-kale/parallax7"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.6.0/parallax7-v0.6.0-darwin-arm64.zip"
      sha256 "0a1c349f14a2b9924a038ff3ba85afd5251fc07b05e54d55e8435762f73b528a"
    end
    on_intel do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.6.0/parallax7-v0.6.0-darwin-amd64.zip"
      sha256 "5780d4c33f2946ebdf6c79475badca39994ed9a86795e5feda6c27e2c8f8af95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.6.0/parallax7-v0.6.0-linux-arm64.zip"
      sha256 "db9bc47ac037739e3ffe727c99f7a49a9d6accd52697ea52112461db465cbee0"
    end
    on_intel do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.6.0/parallax7-v0.6.0-linux-amd64.zip"
      sha256 "2e51fa8ace15d3e7b1baed1dc8a2a11adb057b4894b5a672a67ce15747f82474"
    end
  end

  def install
    bin.install "parallax7"
  end

  test do
    assert_match "watch", shell_output("#{bin}/parallax7 server logs --help 2>&1")
  end
end
