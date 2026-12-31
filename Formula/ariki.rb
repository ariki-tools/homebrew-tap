class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.24.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.24.1/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "5c2b461bf51e789647430b6685b68a8841bdf61d33acec00fed627cd276fd7a9"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.24.1/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "4d85885b3395cef1e0c00001adec40c36b26115b79dd6b7bdf6eb788c4470620"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.24.1/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a4c2745ae09bae9df68c1e5ade1c2559c1441e669966924d97c08b6425e8094c"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.24.1/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3ce7216724300a01484313b2f9d82b91f373b7cbb3c969fd2f0102a28fc4d517"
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
