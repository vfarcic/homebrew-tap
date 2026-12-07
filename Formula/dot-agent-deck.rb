class DotAgentDeck < Formula
  desc "TUI dashboard for monitoring AI agent sessions"
  homepage "https://github.com/vfarcic/dot-agent-deck"
  version "0.51.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.9/dot-agent-deck-darwin-arm64"
      sha256 "09b8e81e44fc88e59c2c658ec3dc3acb5569d742e31e4d7d9b18380950df853a"
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.9/dot-agent-deck-darwin-amd64"
      sha256 "9e6b11fbdc405a7de8b4e6cec7303b5a323767c2ebcf8c29633cdac93ca07c5d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.9/dot-agent-deck-linux-arm64"
      sha256 "e4f2e87b3574ee23d2d28bb26de9f9acf8ec779ac083ffbe12daec3840083ac4"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.9/dot-agent-deck-collector-linux-arm64"
        sha256 "e233683f4d8844bfb59b20897d824392a514ac858632a4ee273c8654282b7155"
      end
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.9/dot-agent-deck-linux-amd64"
      sha256 "56063c2606c8b090182c926422251a0b14fe7f42ac3cfdf79348640f6aed1c25"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.9/dot-agent-deck-collector-linux-amd64"
        sha256 "264048d9dc4c418af7a02ceb413c1f6c88ba3013fe30e49947b82409aba6fc63"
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
