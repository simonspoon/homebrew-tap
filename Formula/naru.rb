class Naru < Formula
  desc "Local-first workspace for planning and running work with Claude Code agents"
  homepage "https://github.com/simonspoon/naru"
  version "2.36.0"
  license "MIT"
  revision 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.36.0/naru-darwin-arm64"
      sha256 "fc56c238fde6ba1fa8f0ef6387ae19cdaf4a0a84a7a0546ceb3c8b6d382254a7"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.36.0/naru-darwin-amd64"
      sha256 "c8978817552b69eb0f9345294231fbc56582ab19e7318a53171a52295fe7d150"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.36.0/naru-linux-arm64"
      sha256 "512863c823184c7579bafeaac2bca26af7c211ac14cddf9ea3fa4ddf640fff06"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.36.0/naru-linux-amd64"
      sha256 "7064554cd95427ded29830b93225e44105203f9d9645ab8b26d15ccd34e642d6"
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
