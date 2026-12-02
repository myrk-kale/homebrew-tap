class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.32.0/ataraxia-v0.32.0-universal-apple-darwin.tar.gz"
    sha256 "0434b8d4faabc963c1e3e8df2c406e2997bba0570bb07c9f0b44df1f07ab4612"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.32.0/ataraxia-v0.32.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "257e8ef31709c85d15e7c264515b9432d1ece4c97821332378cbda0fcea42b0d"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.32.0/ataraxia-v0.32.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7440113abea13bed45f26de9c5981fb6e71bd24f95e2d81e83b4e04299f0e434"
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
