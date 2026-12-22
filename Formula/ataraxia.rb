class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.53.0/ataraxia-v0.53.0-universal-apple-darwin.tar.gz"
    sha256 "60786967593a32dcf4d6320a05824abb8d1a9899406baf1a0a6d9874ab538953"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.53.0/ataraxia-v0.53.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "c1a4a5cdd23313679201aa1622794b357e15fb22656f96319ed3d91ac8f4c8f6"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.53.0/ataraxia-v0.53.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "de342c3adf4284428f9a846c6229447a86c9f18b552c93f4f711831e2c02207d"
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
