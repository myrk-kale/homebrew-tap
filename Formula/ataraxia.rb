class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.51.2/ataraxia-v0.51.2-universal-apple-darwin.tar.gz"
    sha256 "65c37e3a044748d8cae22176c9aebd0e179496d8d9ab051e888f5a7779ee6062"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.51.2/ataraxia-v0.51.2-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "0a5ce06e766d7ec36778667d9588aed36318327cba2f403be30d26261b4fed6c"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.51.2/ataraxia-v0.51.2-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "5150bf5909dc2e9df5945a2af4aee3636b0054a85024157b321c71774b81c272"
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
