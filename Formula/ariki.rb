class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.24.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "9123b5640dcd28280f3c31e1d9d42c62dbe6120d2e24411f84052e56eb9dcfcc"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.24.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "a649b01086ab16d5de824b781f85a35062d814f3e8142fda4a6679961624e504"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.24.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ed8f85591ab0ce3c3334f18a21860d2b8660d1f95b8ac26504e87a1384e6378"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.24.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0cc573e711c8b706a079192648e985c6f851daa51f04f843561221c40eb059b7"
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
