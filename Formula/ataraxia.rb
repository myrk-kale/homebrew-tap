class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.43.1/ataraxia-v0.43.1-universal-apple-darwin.tar.gz"
    sha256 "45dce100c5f62d1d3a1e82a2189c5c0e0208295016e1140cc44fe33ad4f4bd31"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.43.1/ataraxia-v0.43.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "c0f5a24447c04ab233f083a41bb1483f6507ccfb3b64754ca59d4c74c1adf324"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.43.1/ataraxia-v0.43.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "d942c671d62b2904c007dbc15e2be5429ed921c81c22b101cf986ad4b5754c26"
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
