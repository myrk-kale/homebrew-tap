class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.46.0/ataraxia-v0.46.0-universal-apple-darwin.tar.gz"
    sha256 "1a97518bfc5ea2efff86cb7c95c6e552283dac45f258ea10aab5a8751010aa68"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.46.0/ataraxia-v0.46.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "83f3cbbd69a211e7994664eecc948010967b81f00b1c053e480c9378023e90d4"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.46.0/ataraxia-v0.46.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "eeca7fb640489ec4a5f1c9f7e266baf9464ef21d895dedb8674ae81c1895190e"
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
