class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.43.0/ataraxia-v0.43.0-universal-apple-darwin.tar.gz"
    sha256 "479ef63aede383218494b07f1b9e178891bd51e1026fa5af2d4ccae6c919f200"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.43.0/ataraxia-v0.43.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "95f383eecaf8ecec8d105b07b913510d4ff9ac2d7101d611ae4f3badbf3d889c"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.43.0/ataraxia-v0.43.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a3bc78c71846e025ccec379d55fbc7e1d77dd9c9ba45edbaf25d79bc59f0098e"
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
