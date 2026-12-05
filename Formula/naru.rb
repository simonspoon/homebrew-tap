class Naru < Formula
  desc "Local-first workspace for planning and running work with Claude Code agents"
  homepage "https://github.com/simonspoon/naru"
  version "2.37.0"
  license "MIT"
  revision 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.37.0/naru-darwin-arm64"
      sha256 "8e915d32f5538ebd241b00a088d1e244248932769c45ba4c3f6b2ef7951a9e4b"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.37.0/naru-darwin-amd64"
      sha256 "3595e0ccf4deeafcf2d3eaa083422ea93ebf922d6e337f43bd19f07dfcfb957a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/simonspoon/naru/releases/download/v2.37.0/naru-linux-arm64"
      sha256 "733aa7f70e5234b33d0bb196ffef865af47597e821564382d0bedaa680b300de"
    else
      url "https://github.com/simonspoon/naru/releases/download/v2.37.0/naru-linux-amd64"
      sha256 "728232ada827a833ea6c26a288d4e135860eafb299b1a523860cfc7ed9f7f4ad"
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
