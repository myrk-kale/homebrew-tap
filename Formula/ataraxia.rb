class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.47.0/ataraxia-v0.47.0-universal-apple-darwin.tar.gz"
    sha256 "dc37c65b61cc47dd925e8b65e3e170c72acf116982f4a6981436a81db98910e0"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.47.0/ataraxia-v0.47.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "745cacabf522fd11d8356d133af9c43b9bdaabb483345d599e4c6632859ce3de"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.47.0/ataraxia-v0.47.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ec17ee7daf2da432c44f507d93e56782b2e6682d4d04130706376b8775389727"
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
