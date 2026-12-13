class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.42.0/ataraxia-v0.42.0-universal-apple-darwin.tar.gz"
    sha256 "abcca6bc7b4d13942836cafc3e6e8582e9f369a4b9095ecdb280f262c5a8c3da"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.42.0/ataraxia-v0.42.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "31f9d5a4221db48bde66f1b5a24c5879f487c4245181417204b7fdf23d855612"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.42.0/ataraxia-v0.42.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "2b4317a3bec9c80412df877ef601b84fa865703d386d34289e067ce7e5b0c89b"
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
