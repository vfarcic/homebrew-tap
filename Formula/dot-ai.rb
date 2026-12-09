class DotAi < Formula
  desc "CLI for the dot-ai Kubernetes AI assistant"
  homepage "https://github.com/vfarcic/dot-ai-cli"
  version "2.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-ai-cli/releases/download/2.4.1/dot-ai-darwin-arm64"
      sha256 "3e27604ce83d3ad49618531c71a72601d5080887caf001fbf77cdcb0f2517528"
    else
      url "https://github.com/vfarcic/dot-ai-cli/releases/download/2.4.1/dot-ai-darwin-amd64"
      sha256 "d670810a7b2170ee478532cb718c4ec3a18b36cec6c052a8ef05db3348e2b07a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vfarcic/dot-ai-cli/releases/download/2.4.1/dot-ai-linux-arm64"
      sha256 "ee7821cbea8cfa86d27e5b4c79813eb323d15f44c3c1ecd24ba261f164e018f5"
    else
      url "https://github.com/vfarcic/dot-ai-cli/releases/download/2.4.1/dot-ai-linux-amd64"
      sha256 "e7516e929e44f3695c033b5e404b21243f6e4375acfd45a1b315a716a500b0fe"
    end
  end

  def install
    bin.install Dir["dot-ai-*"].first => "dot-ai"
  end

  test do
    assert_match "dot-ai", shell_output("#{bin}/dot-ai --help")
  end
end
