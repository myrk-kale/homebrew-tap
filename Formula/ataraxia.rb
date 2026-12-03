class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.35.0/ataraxia-v0.35.0-universal-apple-darwin.tar.gz"
    sha256 "e4ed16a9e63e170c32ac0e6f73ed8de754cb31a61ef7bfd9e5a198bd591bd724"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.35.0/ataraxia-v0.35.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "96e1279903d9ec5a06edca666ce631c26a892325efd03abc5ad2f99d1b5ba776"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.35.0/ataraxia-v0.35.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "6c12318a8388474fc2846bc045cc6761ca71fcfc62c3c31ae46c5a50b68b3d77"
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
