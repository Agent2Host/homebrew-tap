class A2h < Formula
  desc "Run agents on Claude Code, Kiro, Codex, Antigravity CLI, or Grok Build CLI"
  homepage "https://github.com/agent2host/agent2host"
  version "0.1.0-alpha.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.7/a2h-v0.1.0-alpha.7-darwin-arm64.tar.gz"
      sha256 "2aac0adbae5a830656799171a9e91965e0680ec538725e75e2e9c6ff868e057b"
    else
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.7/a2h-v0.1.0-alpha.7-darwin-amd64.tar.gz"
      sha256 "b5e1bafc195af569432b78a66b35713fe69e85842078f73f048080c14512d48f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.7/a2h-v0.1.0-alpha.7-linux-arm64.tar.gz"
      sha256 "482104cd64ea540403084fd6b9bbcad1aa8c09c50e1222326d7f11ece59fa63f"
    else
      url "https://github.com/agent2host/agent2host/releases/download/v0.1.0-alpha.7/a2h-v0.1.0-alpha.7-linux-amd64.tar.gz"
      sha256 "c33e4da99dbb44add77acc917e9a4bba01ac3c90857ba55719bf20b8d0900e60"
    end
  end

  def install
    bin.install "a2h"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/a2h version")
  end
end
