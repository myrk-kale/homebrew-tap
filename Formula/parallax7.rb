class Parallax7 < Formula
  desc "Local inference gateway for AI coding tools with WebAssembly extensions"
  homepage "https://github.com/myrk-kale/parallax7"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.5.0/parallax7-v0.5.0-darwin-arm64.zip"
      sha256 "6a4bba912581a7d5ae65a4d6b1b24d973da3e2af480593f34928da5b187eb309"
    end
    on_intel do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.5.0/parallax7-v0.5.0-darwin-amd64.zip"
      sha256 "42e3afd27a37a729f2847f965e9f77007723de421a4c6066d3bf03870845300c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.5.0/parallax7-v0.5.0-linux-arm64.zip"
      sha256 "3db7d8b074d4dbcfd4cbcdc847180b5d506d17a59c1a2ce6cc93d186b658b6e0"
    end
    on_intel do
      url "https://github.com/myrk-kale/parallax7/releases/download/v0.5.0/parallax7-v0.5.0-linux-amd64.zip"
      sha256 "5ae60454fe67c1c1ab90e2f0b866e213250b1847bec04e02fc84edf48798d2f5"
    end
  end

  def install
    bin.install "parallax7"
  end

  test do
    assert_match "watch", shell_output("#{bin}/parallax7 server logs --help 2>&1")
  end
end
