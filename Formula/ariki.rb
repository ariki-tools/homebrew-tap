class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.7.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.3/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "b661473d676dad7c6aff9bc8a0fac93f53281e8aea6d69af87b94d3a573dfb98"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.3/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "bb4592324533bee3797430ae8f6f169757cdadaf20abf2f3f95b576f4d953603"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.3/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "776d1eb3ade013d884f226fd4cb03519e419618807f93545a54602685471238e"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.3/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ca024da5ae9b09656f60485cdf042e379a8625e75df5292714b22bded7df6d7"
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
