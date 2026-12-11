class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.41.0/ataraxia-v0.41.0-universal-apple-darwin.tar.gz"
    sha256 "6243bf3c5be2f63ea71056b819eb8c578e3e7316133ad47b8ea86150d162b46b"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.41.0/ataraxia-v0.41.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "af9f534a7c0b83617083bc04bd536236ef68cb25066e106914dacedc9439d320"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.41.0/ataraxia-v0.41.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "fa963db627bbe86f784605661d6178ec80fab7e4cb5dee80aeeeb51d45a6460c"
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
