class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.50.0/ataraxia-v0.50.0-universal-apple-darwin.tar.gz"
    sha256 "b5b3765427690b3396189e837106745dc7a61ea4a6770a65e078445393bb641d"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.50.0/ataraxia-v0.50.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "e9bb48826905e26fe8f7d563a39874fd66a7146fd17169be1e8d7b0e161e043f"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.50.0/ataraxia-v0.50.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "cb1a67da66dffb192806acaf5e4e89c779e69667db39cb5a164183c7865a2183"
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
