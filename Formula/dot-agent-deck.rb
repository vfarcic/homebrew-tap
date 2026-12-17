class DotAgentDeck < Formula
  desc "TUI dashboard for monitoring AI agent sessions"
  homepage "https://github.com/vfarcic/dot-agent-deck"
  version "0.52.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.4/dot-agent-deck-darwin-arm64"
      sha256 "71077e4c3913e49d9c502440910a843e215b9521973dd35a5034b8b82dc50f12"
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.4/dot-agent-deck-darwin-amd64"
      sha256 "d46b320c6a4ce1f4e2a647c089eaf8241001505b53684852266aaf218ea1f24d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.4/dot-agent-deck-linux-arm64"
      sha256 "51ee38a8c09209bce3a87946d58b871f1702b6e0028c3a29ba5e4db7313a2bc1"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.4/dot-agent-deck-collector-linux-arm64"
        sha256 "1c246235bd6d664b4a90aeeb56a99798d8fcda413b8839a45458e557f644f2d4"
      end
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.4/dot-agent-deck-linux-amd64"
      sha256 "b4383343f2b76d60fbde85e6996028c5b5681736986e01a4622b1ee6c5e22f31"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.4/dot-agent-deck-collector-linux-amd64"
        sha256 "48e27a225fefde93d3c0b3b0e703122b513c507d2422285613b3356af72bb44f"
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
