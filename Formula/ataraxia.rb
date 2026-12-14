class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.45.0/ataraxia-v0.45.0-universal-apple-darwin.tar.gz"
    sha256 "039f9b38a0dce4853810a1655dbf01382cc53ba3b767d0e66e91a2b8212de29e"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.45.0/ataraxia-v0.45.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "02ee2aaa91cb957b43d6daf8129f5995fda056ec35cda35f7d28343b53b13615"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.45.0/ataraxia-v0.45.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "94f349344e62033978ccedc7cee7df0c181f0f6a90c495a7d431983c868080dc"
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
