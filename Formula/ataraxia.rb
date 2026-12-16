class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.48.0/ataraxia-v0.48.0-universal-apple-darwin.tar.gz"
    sha256 "fd60fbb6b143adeb176c6bc9f712712c48fabcc46dc71422310cbe2e89afcc17"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.48.0/ataraxia-v0.48.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "e345890655f120c1ea9c2ac1258d3bed19a4f2f2645347e3317ac60d9fca8b5e"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.48.0/ataraxia-v0.48.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9df2c743be6f8c77275212a48d47fd926d6777a6c331c1f8877d65802b3b307c"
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
