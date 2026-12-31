class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.55.1/ataraxia-v0.55.1-universal-apple-darwin.tar.gz"
    sha256 "3dff1a37673e9e88b82416ef25dcaafce18e9a25d269be0a7d10fe11f02912b1"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.55.1/ataraxia-v0.55.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "fe62f54baf6fa95e5ec7fef3d8f919e37a9111718cb79b8e3686d49f49d7094c"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.55.1/ataraxia-v0.55.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "cd41245516bcc0ce4a543d6b8d6585895b54b0730cb8e2cc988500f303f91e3c"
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
