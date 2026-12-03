class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.36.1/ataraxia-v0.36.1-universal-apple-darwin.tar.gz"
    sha256 "436305079d269fd8e9847eb8f19835a06309b7d0c1572b3370e79d564251f26d"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.36.1/ataraxia-v0.36.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "f90cc0c66f526fbad74b9887d1dfedb156e72f7375f99ee757efaf8995987639"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.36.1/ataraxia-v0.36.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "3113a13dbc482f36d64c7bda5a5f205c9dec710bbd2b04af39c6d1d70d902e60"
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
