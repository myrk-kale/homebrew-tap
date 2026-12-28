class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.54.3/ataraxia-v0.54.3-universal-apple-darwin.tar.gz"
    sha256 "9e69c2b8eebd638c6d9be791d6840ebedc3ccd9b3952cbf1aacd470d3c6f54a1"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.54.3/ataraxia-v0.54.3-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "cbea4e5860c48ba83789cb30859d05d16c8d2cc5eff8201475957d29243e52a1"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.54.3/ataraxia-v0.54.3-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a0d7f152b907a4ed229c84852385bcd47b562b841c5c3803c6fb16644030e316"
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
