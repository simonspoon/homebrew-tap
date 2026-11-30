class Naru < Formula
  desc "Local-first workspace for planning and running work with Claude Code agents"
  homepage "https://github.com/simonspoon/naru"
  version "2.34.0"
  license "MIT"
  revision 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.34.0/naru-darwin-arm64"
      sha256 "b9f282a322656159f0659c6cda37504f424d3cd5677995cedc7ebdb6bd6102df"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.34.0/naru-darwin-amd64"
      sha256 "01407b0ba2b7dc626916345d120d5fdfdc7a8d343e95b654fbd80e618d1148f8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.34.0/naru-linux-arm64"
      sha256 "483e1e4ab84cf71d91c25f5888ddf6b18c057a8034aead9d68c070bf48b13bee"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.34.0/naru-linux-amd64"
      sha256 "6e30355cc06398d917469a6ae6b3078f7aff46e834603d5d96de178faf816bf8"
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
