class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.3.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "55f6f9633fa4f800188ba69799f7d1495679f60fee20651a1709dec2515bcc2e"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.3.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "1e9c058d9f16c3de3e7e7b4c42325e86b62db19bee99ce1445f4a4ac2eec9fcc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.3.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c5b18dc8fdd00755eb86708d86c939cc88fd4c5facff9bd5064d0e0383c6293f"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.3.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b3fd4d35c512af1d72361329af881e4609ad88e8b0f6084e627d650059b547c"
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
