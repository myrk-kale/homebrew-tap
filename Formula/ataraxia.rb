class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.36.2/ataraxia-v0.36.2-universal-apple-darwin.tar.gz"
    sha256 "7053c1f5ae80840d61b4712c00054ed6ec66e9e44bef934061777bc9fd6cfd6e"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.36.2/ataraxia-v0.36.2-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "9fbebe3da8f2d27d765999ba394da4345033f1ec6e54d1f1abd195e6af81b739"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.36.2/ataraxia-v0.36.2-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a375789edb73adfb7d397faf3067ca3992dcf38b35169b1b01dbf574c74ccc20"
  end

  def install
    bin.install "ataraxia"
    doc.install "README.md", "CHANGELOG.md", "LICENSE"
  end

  def caveats
    s = <<~EOS
      `ataraxia` opens the app. While it runs, the agent of each chat reaches it through a local
      HTTP API, and is told how, so there is nothing to register.
    EOS
    if OS.linux?
      s += <<~EOS

        The window needs GTK 3 and WebKitGTK 4.1 from your distribution:
          Debian, Ubuntu: sudo apt install libwebkit2gtk-4.1-0 libgtk-3-0
          Fedora:         sudo dnf install webkit2gtk4.1 gtk3
      EOS
    end
    s
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ataraxia --version")
  end
end
