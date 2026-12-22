class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.54.1/ataraxia-v0.54.1-universal-apple-darwin.tar.gz"
    sha256 "be3a5c80c8cd7d463322bb13c4c84e56b170ce2545bdcba3e81d7800ee4fd3b3"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.54.1/ataraxia-v0.54.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "e23679b044a588548dd6ba627b78d5730b36a7e721f7b9e964de36455010a8a8"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.54.1/ataraxia-v0.54.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e99a65bf730f8152a0ea889220a4ac660d54f170bd488e52e5196733476fe896"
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
