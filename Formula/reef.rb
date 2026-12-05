class Reef < Formula
  desc "Single-binary local AI gateway, failover router, WebUI & 5-tab TUI for coding agents"
  homepage "https://github.com/0xfelixli/reef"
  version "0.1.0"
  license "MIT"

  on_arm do
    url "https://github.com/0xfelixli/reef/releases/download/v0.1.0/reef-darwin-arm64.tar.gz"
    sha256 "043e856380dfa8d0bb00ccd21b1cd300720538252b04a9cec7ceab733fffd71a"
  end

  on_intel do
    url "https://github.com/0xfelixli/reef/releases/download/v0.1.0/reef-darwin-amd64.tar.gz"
    sha256 "fe4b4c310f4c7959254e07211723ce9b243e069890be49ca136def9ba1f5c458"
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
