class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.39.0/ataraxia-v0.39.0-universal-apple-darwin.tar.gz"
    sha256 "5009f3a607400954fb8ad833331b773095af8d76f0d0236d6f16152f7cec0981"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.39.0/ataraxia-v0.39.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "1c205597642002c1816a11f24ec47f64dbb1301be89278b672193b2f0fa4588b"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.39.0/ataraxia-v0.39.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "75ffa75f2e1727e61dea4ae6028590ca1aadfac73c2ad1ad1e6f3536f58aff41"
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
