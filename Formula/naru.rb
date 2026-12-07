class Naru < Formula
  desc "Local-first workspace for planning and running work with Claude Code agents"
  homepage "https://github.com/simonspoon/naru"
  version "2.38.0"
  license "MIT"
  revision 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.38.0/naru-darwin-arm64"
      sha256 "934aa60fa799ad0957d7f78100c86d6556abfaffaa498ad66c80aa7e424cf71a"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.38.0/naru-darwin-amd64"
      sha256 "dc8bb6ff48d90085d049ba3f8b793b97afef26299702b1e0bab9cc6a5ba7664d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.38.0/naru-linux-arm64"
      sha256 "7b545028d0f1f567db5265b9de07b5276721bc5481eaede84ea12ba0e9274491"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.38.0/naru-linux-amd64"
      sha256 "2d8f9590fc11650764b4656617423bc3d710878ae7f0b23619f18e15e6ba1ea4"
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
