class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.54.0/ataraxia-v0.54.0-universal-apple-darwin.tar.gz"
    sha256 "62d02ab88a03b88ef9c78f88d6315524c7cb2ca84b0b377f3743c9ced3d3e92b"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.54.0/ataraxia-v0.54.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "e2fc7a4ed28159488ddb587828430de4e69c0c560f7d6431cc8f42c9ad5b21aa"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.54.0/ataraxia-v0.54.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e99445845a0a7b408a04f480bd3e15832ed7a172e7b28353cce78da044af9cc5"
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
