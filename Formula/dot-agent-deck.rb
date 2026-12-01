class DotAgentDeck < Formula
  desc "TUI dashboard for monitoring AI agent sessions"
  homepage "https://github.com/vfarcic/dot-agent-deck"
  version "0.51.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.7/dot-agent-deck-darwin-arm64"
      sha256 "d37d6b5ee275050ab95ad3ca7f37ad9e018afe9e0e16f6e83b15501c2eab9c24"
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.7/dot-agent-deck-darwin-amd64"
      sha256 "275c0084bba264cdb9173b530a909d4be6ea37eea734cf2f4acb5702cf19bf60"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.7/dot-agent-deck-linux-arm64"
      sha256 "7bb5440f1f0b75c271e485e3ea5e896ef31ad206b5dc084204641bd60da23349"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.7/dot-agent-deck-collector-linux-arm64"
        sha256 "95ebc1bb821c59badc1266a21b5d850b16774f10f76b474617190de5b6085edb"
      end
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.7/dot-agent-deck-linux-amd64"
      sha256 "2104b4aa964a8d50fe89300803ed6979fbec3a43241ce414c6c19fb9ed55cdf4"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.7/dot-agent-deck-collector-linux-amd64"
        sha256 "99fa15720d7896c7215675331b14978a129e83ea6f0364d11b0bd17fb9224482"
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
