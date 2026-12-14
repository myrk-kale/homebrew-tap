class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.44.0/ataraxia-v0.44.0-universal-apple-darwin.tar.gz"
    sha256 "2be97ccb56d1f9324e722199e7b2a089b38a5d0cc5ae21f10f0dae0e1ab25e83"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.44.0/ataraxia-v0.44.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "d70f1333426725891106b3ba6b1aaf510ed3bb99f5c5918602c272ad13766f4a"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.44.0/ataraxia-v0.44.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "87ca94d741bbae70c15acaae29c401cb50031c0bb08859ea7b010503dc45cdd9"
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
