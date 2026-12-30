class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.20.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "c594c09e8487fbccf135e1751a6bfa111d8859335865a4a7cfaecf13b1ac10e0"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.20.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "0b57d1d2720fce84e816fd17aeda3f211a4c5c4c7b70b7669c2773d6abb3cbf3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.20.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b7af9f10dbd9c127f81157838f6240750d8c2fed22e2d654adc008a474051e0e"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.20.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80ae52746c67cb4174c86e17faab38bb4d5ac04e572400099b0baa158102c964"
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
