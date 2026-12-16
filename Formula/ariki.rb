class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.5.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "33e4ffa2304ebde18ab98da91785f3f42b682eea6c78fa13cb027adf70a3c703"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.5.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "f535aefe9efa3c304b7040def809d8871bb0d574d36174d19f78a820fa95a21f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.5.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb039a8fac8ad76036b18076014ed97e121291250ac01d6ddecd4270b7998e84"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.5.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf56b6ef3d0ec76666f73f53444e3ffe1fa3532cc5066aa6a70bb9c9b84d248b"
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
