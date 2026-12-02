class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.34.0/ataraxia-v0.34.0-universal-apple-darwin.tar.gz"
    sha256 "95084db17e7d4a7bb8d3e5f606ed161d61e9ad443bc7ae3a0715395819020489"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.34.0/ataraxia-v0.34.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "b1276698f65b18ff28de3757fa1bf2687530ce5ac5fa105cadd73d7ba2ba867d"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.34.0/ataraxia-v0.34.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ed35bb1d489502084b08b410062ba152c0ee613a806b2497e45831aca9fca9cf"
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
