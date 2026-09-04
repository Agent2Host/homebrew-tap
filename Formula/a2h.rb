class A2h < Formula
  desc "Register an Agent System and run a Named Agent on Claude Code, Kiro, or Codex"
  homepage "https://github.com/agent2host/agent2host"
  version "0.1.0-alpha.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.1/a2h-v0.1.0-alpha.1-darwin-arm64.tar.gz"
      sha256 "0a037db52a8f02156f9c81c86e8b285f2043c572d24d5d6879656317ff09af0c"
    else
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.1/a2h-v0.1.0-alpha.1-darwin-amd64.tar.gz"
      sha256 "c6d2c9d7c197f2f2d5f4d3a58517a43df7f572af79f7a757fccd5a3bf494dbfa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.1/a2h-v0.1.0-alpha.1-linux-arm64.tar.gz"
      sha256 "8c90cc5f9718795702ef9f5460b426a9a6b891836edd7209d48a0e2de134ebeb"
    else
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.1/a2h-v0.1.0-alpha.1-linux-amd64.tar.gz"
      sha256 "16bfec35721200cc0b8ae8df00a869fa7384c9ce443de86e0a79263747c8b45c"
    end
  end

  def install
    bin.install "a2h"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/a2h version")
  end
end
