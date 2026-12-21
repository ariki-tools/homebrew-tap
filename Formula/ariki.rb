class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.2/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "c70d916b1789952436e2b9471541a65e03bc62037374dd2caab8a9f9acb8b79b"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.2/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "70d290bc24574c5490eca6e6459735e836e82640c70385267bd09c23dd5782cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.2/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1f842743715e86284a53a3b0fefe996509a80c58475c42adf91f471b8a423e9e"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.2/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab805b6dee0268f6cac1a34516ce6d51413a6fea169b4fc1fff5bddb341e4a0c"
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
