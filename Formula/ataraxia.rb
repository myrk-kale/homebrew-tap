class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.38.0/ataraxia-v0.38.0-universal-apple-darwin.tar.gz"
    sha256 "0343cda4cfb8a037a4530d15bbd196bfb02346add91a517d32103ede5a401e53"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.38.0/ataraxia-v0.38.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "54612af72a55993520387bb84ac68a534d994321a55b6c8f99c5b0773bdafe5e"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.38.0/ataraxia-v0.38.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "61fc1a2ecafff5d2ca641a682409c7125cce48869849256cd011d16c8a2431b0"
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
