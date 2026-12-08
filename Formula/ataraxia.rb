class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.40.0/ataraxia-v0.40.0-universal-apple-darwin.tar.gz"
    sha256 "4bd96ff6eba8e9a781ccad70d69cb90029d68590da4cad056b490b80c2d42d95"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.40.0/ataraxia-v0.40.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "e95cc3ad95ec805a28c801fad14d6698869e63eb2c739774a44421a47cd579ff"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.40.0/ataraxia-v0.40.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a74b71cc040332bb6e0149907f09f82d1846b2f70b21589a4f5653f2d49bc326"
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
