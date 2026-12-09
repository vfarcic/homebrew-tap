class DotAgentDeck < Formula
  desc "TUI dashboard for monitoring AI agent sessions"
  homepage "https://github.com/vfarcic/dot-agent-deck"
  version "0.52.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.0/dot-agent-deck-darwin-arm64"
      sha256 "d72befc3823b35f7460f05e413b942522aa51c6f2d68e949a16a619690d38863"
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.0/dot-agent-deck-darwin-amd64"
      sha256 "756870916c25b5e817de9e80336a3bd05101b52a4fa8f2e2442113397194528d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.0/dot-agent-deck-linux-arm64"
      sha256 "9d3c3836acde74d1f26c5fe6e928bdc2194e839f6862047248383ec5d49a5c56"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.0/dot-agent-deck-collector-linux-arm64"
        sha256 "e567709d2d6a01a237362958ee417191d2f4324a2794c64e517d1821f52517a1"
      end
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.0/dot-agent-deck-linux-amd64"
      sha256 "4dfca5b6a5b4caca6f80ff29feff7e98b02b64bb11590431cc88ebf70d2e56d6"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.0/dot-agent-deck-collector-linux-amd64"
        sha256 "6ca892b2b8ce0543358a26bcf3f2de1ff33397537ca4610504b705de1a6b61d5"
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
