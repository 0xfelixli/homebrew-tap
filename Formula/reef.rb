class Reef < Formula
  desc "Single-binary local AI gateway, failover router, WebUI & 5-tab TUI for coding agents"
  homepage "https://github.com/0xfelixli/reef"
  version "0.2.0"
  license "MIT"

  on_arm do
    url "https://github.com/0xfelixli/reef/releases/download/v0.2.0/reef-darwin-arm64.tar.gz"
    sha256 "694c1c9b0b30b30ce299c8878b1d9ad66320c88bc77723a217255d1ef65bcd0e"
  end

  on_intel do
    url "https://github.com/0xfelixli/reef/releases/download/v0.2.0/reef-darwin-amd64.tar.gz"
    sha256 "b674155dd19b7434eb41895e88d6ad7c00e61fb5119089138206131befc6e757"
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
