class DotAgentDeck < Formula
  desc "TUI dashboard for monitoring AI agent sessions"
  homepage "https://github.com/vfarcic/dot-agent-deck"
  version "0.52.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.3/dot-agent-deck-darwin-arm64"
      sha256 "50f805ea51c4aeb4d0ee20b11775775a2d72e6bd06d2cc02f0462e5a13865c4b"
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.3/dot-agent-deck-darwin-amd64"
      sha256 "7c42d1bfb6e12fbe41559b8d666e9100ed75cd79edc907add6f71f5ca304b7ce"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.3/dot-agent-deck-linux-arm64"
      sha256 "a09bbf9b370a546754f04128791327197ea01799df4a4fdd439f599eaf7f6fdb"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.3/dot-agent-deck-collector-linux-arm64"
        sha256 "7e76dc4220ba544bda7a97bbcb30626d4c1d571ade37d7694553e2aafe41c4f7"
      end
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.3/dot-agent-deck-linux-amd64"
      sha256 "e88913c696f3ef417caa00b7f417291a39719b5323e5dc61be371f7722e5f0f6"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.3/dot-agent-deck-collector-linux-amd64"
        sha256 "d1a20b35438778a3c21a7d4b061b0eb70e8e76c42f134474a714df62d51e6552"
      end
    end
  end

  conflicts_with "dot-agent-deck-beta",
    because: "both install a `dot-agent-deck` binary; only one channel can be active at a time"

  def install
    bin.install Dir["dot-agent-deck-*"].first => "dot-agent-deck"
    if OS.linux?
      resource("collector").stage do
        bin.install Dir["dot-agent-deck-collector-*"].first => "dot-agent-deck-collector"
      end
    end
  end

  test do
    assert_match "dot-agent-deck", shell_output("#{bin}/dot-agent-deck --help")
    assert_match "dot-agent-deck-collector", shell_output("#{bin}/dot-agent-deck-collector --help") if OS.linux?
  end
end
