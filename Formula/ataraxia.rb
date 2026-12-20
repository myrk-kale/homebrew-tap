class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.51.0/ataraxia-v0.51.0-universal-apple-darwin.tar.gz"
    sha256 "5dbce78ea23549d65b69f63f2a2a234d9103e3bcc4b8e053ecffbbf5b983d53e"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.51.0/ataraxia-v0.51.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "475f9e1a7aa56daba230bed1cfac65a6881e2ea592a6674b1933ae89c1474679"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.51.0/ataraxia-v0.51.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7fb633e45e3196b1b179779b3294459d37c050079a05c876e10c87a9d2c07718"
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
