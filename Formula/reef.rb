class Reef < Formula
  desc "Single-binary local AI gateway, failover router, WebUI & 5-tab TUI for coding agents"
  homepage "https://github.com/0xfelixli/reef"
  version "0.2.1"
  license "MIT"

  on_arm do
    url "https://github.com/0xfelixli/reef/releases/download/v0.2.1/reef-darwin-arm64.tar.gz"
    sha256 "5c0ceb6997aa128090a19fa2e979a3568402391a1fcede1f2a4cbf29098408be"
  end

  on_intel do
    url "https://github.com/0xfelixli/reef/releases/download/v0.2.1/reef-darwin-amd64.tar.gz"
    sha256 "49b3ade2cd0b9eaba33e345c7684615071f09259a672455511aba96586a77961"
  end

  def install
    bin.install "reef"
    generate_completions_from_executable(bin/"reef", "completion")
  end

  def caveats
    <<~EOS
      Quick start:
        reef init
        reef up
        reef web   # Open embedded WebUI (http://127.0.0.1:8318)
        reef tui   # Open 5-tab terminal dashboard

      Sync coding agents:
        reef sync codex
        reef sync pi
        eval "$(reef env claude)"
    EOS
  end

  test do
    assert_match "reef", shell_output("#{bin}/reef --help")
  end
end
