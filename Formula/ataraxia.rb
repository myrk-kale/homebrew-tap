class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.42.1/ataraxia-v0.42.1-universal-apple-darwin.tar.gz"
    sha256 "bca16953c2e25317b8abac1649bf77503e5dd7ed0c353d22c93f792440e4612f"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.42.1/ataraxia-v0.42.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "29d814fd1476309fea0bd587ce220a250536712ae878130efce933900a137c03"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.42.1/ataraxia-v0.42.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "4260a1e0f028ff9b3a6e2aa1b7818c986011964632fc49352a71f50398b9ce4c"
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
