class Naru < Formula
  desc "Local-first workspace for planning and running work with Claude Code agents"
  homepage "https://github.com/simonspoon/naru"
  version "2.39.0"
  license "MIT"
  revision 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.39.0/naru-darwin-arm64"
      sha256 "78233eac25e02b9b6b271cce2838870f5a7d44a781b62e271165fa634b66a6e3"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.39.0/naru-darwin-amd64"
      sha256 "b4f350480f398a9e0b034f1ad3fdcb628d65ed8d87223f77147c3cbc4be9d0b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.39.0/naru-linux-arm64"
      sha256 "7afc0c0f68016797b4c72b56709023f5398f702d6656315e6b667d29c49512cd"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.39.0/naru-linux-amd64"
      sha256 "52f8b6cf33c4302e25862fddcaef028a44a066db6be84829b9c206d535c62da3"
    end
  end

  def install
    binary = Dir["naru-*"].first || "naru"
    bin.install binary => "naru"
  end

  def caveats
    <<~EOS
      Run Naru as a background service:
        brew services start naru
      then open http://127.0.0.1:7770
    EOS
  end

  service do
    run [opt_bin/"naru", "serve"]
    keep_alive true # the UI restart exits 0 after spawning a child; launchd reaps it, so relaunch
    working_dir Dir.home
    log_path var/"log/naru.log"
    error_log_path var/"log/naru.log"
    # launchd's PATH lacks claude (~/.local/bin); agents are spawned by name.
    environment_variables PATH: "#{Dir.home}/.local/bin:#{std_service_path_env}"
  end

  test do
    assert_match "naru", shell_output("#{bin}/naru --help")
  end
end
