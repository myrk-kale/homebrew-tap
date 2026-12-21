class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.51.1/ataraxia-v0.51.1-universal-apple-darwin.tar.gz"
    sha256 "c34faeea1897a164b71addbcf41bdce7673e755971c63777ce7c58887b6de993"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.51.1/ataraxia-v0.51.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "a77a4187b00afe71225ec56021769fd49cdb4dd132ef2072dd81931cc6fff76a"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.51.1/ataraxia-v0.51.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ce1559ca0ab13142e5c01bd5cb00db23ab6e4e580b7eb6a04d69ec3bdc76e748"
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
