class Naru < Formula
  desc "Local-first workspace for planning and running work with Claude Code agents"
  homepage "https://github.com/simonspoon/naru"
  version "2.33.0"
  license "MIT"
  revision 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.33.0/naru-darwin-arm64"
      sha256 "f4f9a0483bdfac118273b7045d98c033d7e9dfcee91ebcc13f8c7988f6913fe7"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.33.0/naru-darwin-amd64"
      sha256 "28b4bb3f3d2ec6f60b66beecc1c37b5729f73526d1d0254c7bce1b385b20a310"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.33.0/naru-linux-arm64"
      sha256 "41f2f621baa1d622d0d02ef47fd6c18db56cdc9d6446f6a3e538dae56afe548f"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.33.0/naru-linux-amd64"
      sha256 "b88f12b67e2a0dcdfd3c8247e7696aaa959eb33a3d2623143a48bca48215eec7"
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
