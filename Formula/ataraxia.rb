class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.52.0/ataraxia-v0.52.0-universal-apple-darwin.tar.gz"
    sha256 "84d47dda168e7fd7949024ff78b61c4c94d0dc9c8984a7255fde1895faa059c9"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.52.0/ataraxia-v0.52.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "63ca5343178af69fe23cdca0ecced4789dc843856ffe82d263693b9776b71288"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.52.0/ataraxia-v0.52.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "43301a141de9010172d25d2dde15a16b5ebaa3c82f3ab49417b6ab10e5d132c9"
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
