class DotAgentDeck < Formula
  desc "TUI dashboard for monitoring AI agent sessions"
  homepage "https://github.com/vfarcic/dot-agent-deck"
  version "0.52.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.2/dot-agent-deck-darwin-arm64"
      sha256 "a89ff50261c6a03b54ad07362eeffb5cb2dad3fa49821af7afb344d61152d80d"
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.2/dot-agent-deck-darwin-amd64"
      sha256 "4df6a74ac0545d71ba2770a06452e519e24673df653b33952e26bded021cacee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.2/dot-agent-deck-linux-arm64"
      sha256 "dabbdc908b1937c4741e0153940ed97e86410779efcce039035d07358d2a0c9d"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.2/dot-agent-deck-collector-linux-arm64"
        sha256 "e0a02e1ebc6aa9ab00709ba1cd0bc3eef31f838ba9201d04d5ee56c4e9bab81d"
      end
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.2/dot-agent-deck-linux-amd64"
      sha256 "c0548ee3be55b7c05ce0ceae9ec9e71cca72bf2e47275e0f8d9edfe203ab88e5"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.52.2/dot-agent-deck-collector-linux-amd64"
        sha256 "e3c29cf4eec7ffa2b19c8e9aa9c1eef531df4ef31e9375da7ad61817cf9bf102"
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
