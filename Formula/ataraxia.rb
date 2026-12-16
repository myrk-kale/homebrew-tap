class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.49.0/ataraxia-v0.49.0-universal-apple-darwin.tar.gz"
    sha256 "fe04633a609e96c857e29129a124cac1ad8ee2a9f198dbdb8a31d4a3c4742ff8"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.49.0/ataraxia-v0.49.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "b89366a5feb1fb1d20ee25536f2f1cb683afbdc324850acfc47aa0914966edd9"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.49.0/ataraxia-v0.49.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e3c395c7d4f34feb666660d2ce0a64c0810b92222d2663e5c90c70963843a677"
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
