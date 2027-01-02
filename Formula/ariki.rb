class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.28.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "363a70a539db8bc935de47e8df94518a53f68680136ca19d1de2ef5812cb4796"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.28.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "5ae25197d680fad9b44c811b813f710af9c999171579c0274a74edab24086a8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.28.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b6bfc860922ae2744e809d5ce5543922d4c50a34a5f0fcb38721e1ce86ac2b2d"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.28.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "08f24657262946ba4c80de9d96d3e6aafd81158a185ede036426b3b5e3af2729"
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
