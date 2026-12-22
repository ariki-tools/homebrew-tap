class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.8.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "530687e42bc004cc90431a133401c3133982a0465a51acaede105861cfe20598"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.8.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "3ad0fae81a30761d74b602b94586b4d6ab8f509e1da861b45decf818e7f8e8f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.8.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd50d1566f4267c1d6f94082ab04ef72c3839bcadd883d0c1596e680219ea8dc"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.8.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "daae6c2ebf841524dc99391d140110444b23867a1da5998f5a7f26b27c5f42f6"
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
