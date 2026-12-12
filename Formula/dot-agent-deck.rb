class DotAgentDeck < Formula
  desc "TUI dashboard for monitoring AI agent sessions"
  homepage "https://github.com/vfarcic/dot-agent-deck"
  version "0.52.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.1/dot-agent-deck-darwin-arm64"
      sha256 "3b3f7bf78b641fbd76120193e8fd2d17bfa923fb7bba2686b9f6e04c738af6d1"
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.1/dot-agent-deck-darwin-amd64"
      sha256 "9239fa4514a64fa651b15d5bbdebb601b8a577289a4c2a07f8641e2243526598"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.1/dot-agent-deck-linux-arm64"
      sha256 "9b895f3c6354488348ee1fc36ed57f216765ecd167c0b08b219483d2d546066e"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.1/dot-agent-deck-collector-linux-arm64"
        sha256 "00d183240291483bfcec40eaeca310be8e58f0ab6c9fba6e40f6c56147e2218d"
      end
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.1/dot-agent-deck-linux-amd64"
      sha256 "bbe041c375be435c2669d6f5b6f90aad5f88b5eba5b9e749bb5f079656dd1051"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.1/dot-agent-deck-collector-linux-amd64"
        sha256 "a695d8ea26edd80dd636137946579d37f046718d5e0eb9b4186d65a68c206bc5"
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
