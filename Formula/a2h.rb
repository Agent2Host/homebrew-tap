class A2h < Formula
  desc "Register an Agent System and run a Named Agent on Claude Code, Kiro, or Codex"
  homepage "https://github.com/agent2host/agent2host"
  version "0.1.0-alpha.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.2/a2h-v0.1.0-alpha.2-darwin-arm64.tar.gz"
      sha256 "6eac965917cfbf0cba1bbf39797eb3b400da014c01966526f0be9796285f624f"
    else
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.2/a2h-v0.1.0-alpha.2-darwin-amd64.tar.gz"
      sha256 "a10bbf9868c5529ca93abc06976c67718c045d28440b42490e438a3703c4a802"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.2/a2h-v0.1.0-alpha.2-linux-arm64.tar.gz"
      sha256 "a199b30d1b11ceab059361e924a9a73a8457b01d7eaf4367d7274f54e1e7ab8a"
    else
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.2/a2h-v0.1.0-alpha.2-linux-amd64.tar.gz"
      sha256 "3bda6ed803cc907c8b7bd4d5873c54f96166d4e914d730de2649d348fbf0f2d6"
    end
  end

  def install
    bin.install "a2h"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/a2h version")
  end
end
