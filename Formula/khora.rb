class Khora < Formula
  desc "Web app QA automation CLI via Chrome DevTools Protocol"
  homepage "https://github.com/simonspoon/khora"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/khora/releases/download/v0.4.1/khora-darwin-arm64"
      sha256 "f9ff0fe915448799c378a6db24032efb3c9d5039c196b29c107c8dd7efc40a91"
    else
      url "https://github.com/simonspoon/khora/releases/download/v0.4.1/khora-darwin-amd64"
      sha256 "7537b29f155803650eaeb066cd0bac901b97bd988c80b7b4538b1f12070c1f5b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/khora/releases/download/v0.4.1/khora-linux-arm64"
      sha256 "16ac75452caf0a0224894033f141fd9efb0ad0a9f6c4d34b13b04792bea1dc5b"
    else
      url "https://github.com/simonspoon/khora/releases/download/v0.4.1/khora-linux-amd64"
      sha256 "f20e053f2a931c16a722a02186b6d41a368f21cdbaf8ce69bac7a3c3e7b3e4c6"
    end
  end

  def install
    binary = Dir["khora-*"].first || "khora"
    bin.install binary => "khora"
  end

  test do
    assert_match "Web app QA automation", shell_output("#{bin}/khora --help")
  end
end
