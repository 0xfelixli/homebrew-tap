class Manta < Formula
  desc "Sleek Go CLI, TUI & macOS menu bar proxy manager with embedded mihomo engine"
  homepage "https://github.com/0xfelixli/manta"
  url "https://github.com/0xfelixli/manta/releases/download/v0.5.1/manta-darwin-arm64.tar.gz"
  version "0.5.1"
  sha256 "14b49c809c4f25d38f5393f1c4b4ab107e82219552c4bfc99768f6f303e88bd6"
  license "MIT"

  def install
    bin.install "manta"
    generate_completions_from_executable(bin/"manta", "completion")
  end

  def caveats
    <<~EOS
      Quick start:
        manta init
        manta sub add main "https://your-clash-subscription-url"
        manta up --tun
        manta tui

      After upgrading (to switch running daemon & menu bar to the new version):
        manta down && manta up --tun && manta menubar -d
    EOS
  end

  test do
    assert_match "Manta", shell_output("#{bin}/manta --help")
  end
end
