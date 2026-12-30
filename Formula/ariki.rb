class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.18.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "55e8896ab8ebdc9b355915c9ce7efc3f3ce867d10bfdebab11ac7fcd8d034d8e"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.18.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "32edac6ad9c9b227037b8d0dd4ee48382fa780669876bca2e49c58e329e93a82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.18.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aabc6f3ec18e1cce9310a947d6ad7d6ec25295bce92232a9ea60ae1768d6c8a0"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.18.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71280f88b17356d780459b70b4ca765e65a4863960b8419fa56cca75a511fb5b"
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
