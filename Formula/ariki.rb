class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.19.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "5bf580e70f2720144dccf59959e3348636911fa771da2e5ac539ef538556cf48"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.19.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "e907a70cdda4f2e61e15effcbe98417a98a4813fe41d997f8ef410c4ffc12b50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.19.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25936bbfbfdab296cf4929871c7a4815aa787df13289fadf77d10641e92d840f"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.19.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "569b63c0c1ef4c6bd65c3f7565adb6bed7c4ac4f262901ec46bcfb3ad863b0fa"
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
