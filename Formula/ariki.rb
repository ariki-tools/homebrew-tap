class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.10.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "b61092cf63832665549702617698b2dc06fd93c925837eac5eb427be35348e3d"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.10.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "9234f58cde2f4c1595249e4314ebf223534c87b22fb09b322c1d8d3de7163de3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.10.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "586f6a517795fd70562d33782815653366fb8618b4f6c7affa2fd22be2dcd996"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.10.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7982c2a0aab0f4b2dbb5716b4af0a37a3400dda8347ee0125f59f16ef4b17ea1"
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
