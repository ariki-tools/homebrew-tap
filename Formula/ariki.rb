class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.8.1/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "af4ef1955c51024e6e356d2a30871dae8a7b222cf900416d3ecf7310952ea3cf"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.8.1/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "6a0f9a892e0cb91f070007399da3953ea8fa1933f2bc2454422be55c7beff094"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.8.1/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23924bea729c87a7e192535cbb909f2da20dcbccc793b7e635a11bc56f123d09"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.8.1/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "645464786ceb646bffdd147ecf2cdd794d800fe78832264bff222ee77ffd3822"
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
