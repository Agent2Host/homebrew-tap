class A2h < Formula
  desc "Run agents on Claude Code, Kiro, Codex, Antigravity CLI, or Grok Build CLI"
  homepage "https://github.com/agent2host/agent2host"
  version "0.1.0-alpha.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.6/a2h-v0.1.0-alpha.6-darwin-arm64.tar.gz"
      sha256 "7dc84f4c5f28982a8bcf2dac481d7df401df93bda25c6c394f3f6cdb5e756708"
    else
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.6/a2h-v0.1.0-alpha.6-darwin-amd64.tar.gz"
      sha256 "ba30db8059864930d31b9723caaf5e63c1be87729a12e5969587367be51bcd89"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.6/a2h-v0.1.0-alpha.6-linux-arm64.tar.gz"
      sha256 "4cc5aedc3748322abd8b4b610fc8fde0badcc67e75ac2ef64f7f809c6b035d17"
    else
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.6/a2h-v0.1.0-alpha.6-linux-amd64.tar.gz"
      sha256 "0ac7463675a1bd5330cad6399ce25db37015174b7d8099585590493f9c35d091"
    end
  end

  def install
    bin.install "a2h"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/a2h version")
  end
end
