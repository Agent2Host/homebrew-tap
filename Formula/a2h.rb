class A2h < Formula
  desc "Register an Agent System and run a Named Agent on Claude Code, Kiro, Codex, or Antigravity CLI"
  homepage "https://github.com/agent2host/agent2host"
  version "0.1.0-alpha.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.5/a2h-v0.1.0-alpha.5-darwin-arm64.tar.gz"
      sha256 "217f5fda96de09aeb1f3b9cd356a167ab0f9c7670297d61753cf30840d04a621"
    else
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.5/a2h-v0.1.0-alpha.5-darwin-amd64.tar.gz"
      sha256 "72cd694ad7f1ee2999d8ef2d5aa20f5f94d63650fb2af15577d0017865640390"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.5/a2h-v0.1.0-alpha.5-linux-arm64.tar.gz"
      sha256 "1d98099902090e26de852d09455c9dca737fbf5cc72cfe3c3bd0dc4a7a3e414f"
    else
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.5/a2h-v0.1.0-alpha.5-linux-amd64.tar.gz"
      sha256 "4cd785036806f57acb92630a2b54787d30f954a82737db8820351ce12e7052f0"
    end
  end

  def install
    bin.install "a2h"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/a2h version")
  end
end
