class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.50.1/ataraxia-v0.50.1-universal-apple-darwin.tar.gz"
    sha256 "99e3506bff3480e9df00f27071ebf3f92634d9b1e8fd2ff7087e5065fe748ad1"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.50.1/ataraxia-v0.50.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "86ad907e6a6f1573c2226cadddd7e41097853324dfeda4077e29ab4aeb59a14c"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.50.1/ataraxia-v0.50.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "295bb2e43a04fae9f2a82a2af0305c5ff3f31f16924853d84b0cac99f13219bd"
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
