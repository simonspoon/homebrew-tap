class Loki < Formula
  desc "Desktop app automation CLI for macOS QA testing"
  homepage "https://github.com/simonspoon/loki"
  version "0.6.0"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/loki/releases/download/v0.6.0/loki-darwin-arm64"
      sha256 "fa31f44141771328b2d41f2c61fcb13991534ce7e2c80b572537269d87813a16"
    else
      url "https://github.com/simonspoon/loki/releases/download/v0.6.0/loki-darwin-amd64"
      sha256 "a59617140b130ef81bde585943e5a83f52d528136df1de1cfe08e518d867f18a"
    end
  end

  def install
    binary = Dir["loki-*"].first || "loki"
    bin.install binary => "loki"
  end

  test do
    assert_match "Desktop app automation", shell_output("#{bin}/loki --help")
  end
end
