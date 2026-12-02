class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.31.1/ataraxia-v0.31.1-universal-apple-darwin.tar.gz"
    sha256 "308aa15d5a6a5c9bd0ed34d6613960154c300c2f547d0369bfd28564c36636db"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.31.1/ataraxia-v0.31.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "f1d133f1318ecd998c5bd073f43850ecb22ac248996b0072bdbe8810a0468efb"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.31.1/ataraxia-v0.31.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "2119cb07a3a2ec75246cc3b2d68826905c9d8e07067ec22c1777e6431bd029b0"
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
