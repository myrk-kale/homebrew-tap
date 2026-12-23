class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.54.2/ataraxia-v0.54.2-universal-apple-darwin.tar.gz"
    sha256 "e0527fadd0ca5fe5f16b27100ace91a68cfdd9f2145e77bb31bea1c2c95e2191"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.54.2/ataraxia-v0.54.2-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "92e0dcb0e8a9841a89a7dff4c1087db0262b622a29ba1c9602f12bb86b53ce57"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.54.2/ataraxia-v0.54.2-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "d7b19131f86cc8d327fe67bbbcd8b8bbc84f3523e519f4248cc1f99cf563e2a9"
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
