class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.40.1/ataraxia-v0.40.1-universal-apple-darwin.tar.gz"
    sha256 "aba27d0d6cdeafd3ae8c4b147c2b4b4edd2e99f84e72b0c7567bc4a4e4e0fc0b"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.40.1/ataraxia-v0.40.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "eb500bdc093576b96d110f95e2d679fbb5ec51eafe7c4e03cb740e67d21f12c5"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.40.1/ataraxia-v0.40.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "da3f7308005b6d9f1fde4bd5571a29bd96e4bdf2222949ad4f7f5323df7504e0"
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
