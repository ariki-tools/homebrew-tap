class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.16.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.16.1/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "9f30d1d0565eb992655d15fa7e2a327598a348d2bf1f5575dbab161df0c51c3b"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.16.1/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "a163c9fa34efbb0a2a99879eb5afb9109d8aacc470bb0a9de524cfc8f3328e58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.16.1/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "65d10629cafe576fc36140f5b83d89c6952b267f339aa93a7dffb1c782bafc1a"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.16.1/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "113948ab801d6262b1d896739bf62848050b4ca7a71624ef912e8ac1bb88c924"
    end
  end

  depends_on "git"
  depends_on "lnds/kimun/kimun"

  def install
    bin.install "ariki"
  end

  def caveats
    <<~EOS
      In each repository: ariki init
      Optional linters for your languages: ariki setup --yes
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ariki --version")
    assert_match "deny", shell_output("#{bin}/ariki guard 'git commit --no-verify -m x'", 1)
  end
end
