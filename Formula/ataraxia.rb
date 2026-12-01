class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.29.0/ataraxia-v0.29.0-universal-apple-darwin.tar.gz"
    sha256 "f99a969e89f9ee8d5595a7a600110619ffa61600ec341ba1b5ff54c5e86901e4"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.29.0/ataraxia-v0.29.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "98be116355d9faa487707a59f092a856ee637505cdcd15e59b5833304821c4a0"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.29.0/ataraxia-v0.29.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "dae1865ddda8455f523cb827b82eadccf2add86d030193c970353c57611293eb"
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
