class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.11.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "277bf71e4f24f0a99ce271a1c691d6d99cac63b4e50aef7de3d1bb1f1ad18c74"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.11.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "47de37f1390dcfb7e9bc7a5e7ebb7dab4240b55e3023953e4188de182926418a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.11.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c59d2e95db4e119466e93ee8510f4ddd0b4b1ef96485498cf19dcdea1a55114"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.11.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96a568bd55125717d7e6b1c9aa9d092ccb3c049c614b5ce014186b07391713f5"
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
