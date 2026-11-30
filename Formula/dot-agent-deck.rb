class DotAgentDeck < Formula
  desc "TUI dashboard for monitoring AI agent sessions"
  homepage "https://github.com/vfarcic/dot-agent-deck"
  version "0.51.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.6/dot-agent-deck-darwin-arm64"
      sha256 "bc41de324a662f38026257fcf6fcb44c7c4b227c748142fb15d2db25c7d474c1"
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.6/dot-agent-deck-darwin-amd64"
      sha256 "e66a0b40778569314e967750838b9f83c2c83cda3599da41b68e63ee818f14d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.6/dot-agent-deck-linux-arm64"
      sha256 "f2fb207ef25bda6c228ffe57d2fc1015ced776cd4bc116e07dde134d42c30faa"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.6/dot-agent-deck-collector-linux-arm64"
        sha256 "63fcf08e87ac21e4a3abb660bfc4af3edf6957b99929428c265cd859d9c3eb98"
      end
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.6/dot-agent-deck-linux-amd64"
      sha256 "05dad70e0d79054144f70265a4911f8a1eb0ab08053d7d18a02767e5b6cb6b78"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.6/dot-agent-deck-collector-linux-amd64"
        sha256 "4e9253b578b997422b6b9b268944ae90586637369bcb51438153f2a175d1bcc9"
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
