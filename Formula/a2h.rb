class A2h < Formula
  desc "Register an Agent System and run a Named Agent on Claude Code, Kiro, or Codex"
  homepage "https://github.com/agent2host/agent2host"
  version "0.1.0-alpha.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.4/a2h-v0.1.0-alpha.4-darwin-arm64.tar.gz"
      sha256 "b55b5491b261660368e1300f85419d0e9a55b3d9ceae2d4ac6d52e9bc680ca6a"
    else
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.4/a2h-v0.1.0-alpha.4-darwin-amd64.tar.gz"
      sha256 "9f25688b39bda9ec4a085233e058c4efcc485a466eb3af3b47b02ace2ea282f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.4/a2h-v0.1.0-alpha.4-linux-arm64.tar.gz"
      sha256 "6c29297f93c508b6c9edc21fa97d51384559eb3ca037b6aa42d51760e90c45de"
    else
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.4/a2h-v0.1.0-alpha.4-linux-amd64.tar.gz"
      sha256 "8a0bd3c88d892a891e4d3bbe8f360613ad0808193894c870543d70ef6654dc27"
    end
  end

  def install
    bin.install "a2h"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/a2h version")
  end
end
