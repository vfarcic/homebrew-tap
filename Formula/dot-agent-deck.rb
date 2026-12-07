class DotAgentDeck < Formula
  desc "TUI dashboard for monitoring AI agent sessions"
  homepage "https://github.com/vfarcic/dot-agent-deck"
  version "0.51.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.8/dot-agent-deck-darwin-arm64"
      sha256 "5088ae99a64122791a785257c073f178ada7dc9f2b7592896a463d4a6b2d263a"
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.8/dot-agent-deck-darwin-amd64"
      sha256 "eedaac3af8a178134c3019f0cfc5f7d5b6b1bea60a50dda828f171b41964ee17"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.8/dot-agent-deck-linux-arm64"
      sha256 "bd5af95932bd8c84de030860c39193b770dfc86a2487dc86eb7254561b4ecdb4"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.8/dot-agent-deck-collector-linux-arm64"
        sha256 "b970627879be2ea7c0c91d0c9813b1d24db9d41d759b3789857c9f23dda9ba20"
      end
    else
      url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.8/dot-agent-deck-linux-amd64"
      sha256 "03d4df94dda80053201f6b82b55cda9ecdc9a2852337224717c863a105adea39"

      resource "collector" do
        url "https://github.com/vfarcic/dot-agent-deck/releases/download/v0.51.8/dot-agent-deck-collector-linux-amd64"
        sha256 "742e41449ba40d02dba2e2d3b08c950eb94b8f9edc9369981c2d1f7e6fb972e4"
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
