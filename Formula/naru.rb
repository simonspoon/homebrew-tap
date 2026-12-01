class Naru < Formula
  desc "Local-first workspace for planning and running work with Claude Code agents"
  homepage "https://github.com/simonspoon/naru"
  version "2.35.0"
  license "MIT"
  revision 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.35.0/naru-darwin-arm64"
      sha256 "2504f6fff2be4871cf52b96551886f529bdcaa62309e449ffc4961a34c2449aa"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.35.0/naru-darwin-amd64"
      sha256 "52dd47fc08a87568a2b3a42376a99d716dd0c11417a684c62092bce8e2b2665f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.35.0/naru-linux-arm64"
      sha256 "aa344028673af66ebc6634847f5afec422e21434f9361c0d82ecedf2e36ab342"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.35.0/naru-linux-amd64"
      sha256 "57cafdc34b76262f3ded62e2a2faee37db1f2f7b86a28324920fadddb71b7cda"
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
