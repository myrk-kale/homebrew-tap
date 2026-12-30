class Ataraxia < Formula
  desc "Desktop environment for agent-assisted software development"
  homepage "https://github.com/myrk-kale/ataraxia"
  license "MIT"

  # Release archives: a universal binary on macOS, one binary per architecture on Linux.
  if OS.mac?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.55.0/ataraxia-v0.55.0-universal-apple-darwin.tar.gz"
    sha256 "77c6148c24ecabf853259a39e2fae39d01e15833522ab9ec165c882d397b1a09"
  elsif Hardware::CPU.arm?
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.55.0/ataraxia-v0.55.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "eaf4a1ae70d81fb5fc328b734a01a411f3570dbedba38dddc87ae60c7dee5aee"
  else
    url "https://github.com/myrk-kale/ataraxia/releases/download/v0.55.0/ataraxia-v0.55.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "a33857bf2e514e6fb35a804e991ffc0a17a986394e9a0a6080f8b26d6324a598"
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
