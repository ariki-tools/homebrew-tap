class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.16.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "af719043a815cc4a45b768e4ab68a6566a84bf33b9dec7794aaa4ff66684efc1"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.16.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "5fd36740de7d3cefed9573178bce04146a9522742715cfe010fd68ed7289f709"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.16.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e7c3182a9916c66ad39f6408fc098fccd799dc9dc6e863eb6f4932e93d0a9d58"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.16.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5335f63b7b39d02ea5e99957b4e4a5726387cbd8dff1b3b1ba58be380ebd33c4"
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
