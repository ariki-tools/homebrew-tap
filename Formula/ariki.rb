class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.25.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "e9430ed1474fa00cbe545eb59a0216baac798bb38b48d8a3d8963b51b710bc22"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.25.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "f35bb94f91e1c213688930314424f7f6c4aa1ba5d87fc33294151390467d2356"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.25.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "064caf05d700e6d6a4eb9b4a3c0d45273f7b0fe88a4d543a72f0acbddf942d80"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.25.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f848b2f515ec442f6319fc123bd1372c11fd5c06a64f1fe5168901265d5658a"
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
