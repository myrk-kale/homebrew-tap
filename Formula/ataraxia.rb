class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.29.1/ataraxia-v0.29.1-universal-apple-darwin.tar.gz"
    sha256 "1d2160fd6b2bc19e71b1b2175b2bccdb2f7f5f01b82c8b40737b99b1084a72bd"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.29.1/ataraxia-v0.29.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "860d6516470ff96454a1699e24b6182dba00264a7c8f9dd86827278e10665a56"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.29.1/ataraxia-v0.29.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "8c3ce5d86d392e33a95faf201ae736bdced62a6dfcc04808e6065be6388dd723"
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
