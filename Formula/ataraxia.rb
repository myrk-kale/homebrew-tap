class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.33.0/ataraxia-v0.33.0-universal-apple-darwin.tar.gz"
    sha256 "56cb73b6fdb6030278cb4e8fb0f6cb400e8c3be4af0182638f0a1839ec5acfd5"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.33.0/ataraxia-v0.33.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "72a59a8f29c338be0ad6b55d9b1be1e76b39ce25faaff9a6c18284cf9a218022"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.33.0/ataraxia-v0.33.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "b18e1981a8f91a1b0f51016fce0c52f1bb4077062d94b354239171d466fedef1"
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
