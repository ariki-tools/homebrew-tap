class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.13.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "4579acc81d17a036abd5dee3d83cce375f652f2d20840b85f685ba71bfee22e0"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.13.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "124fe1a670ec278164c27fcd4509a1d5abf4e42ed4a11e1ac09142235e902708"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.13.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "13ce19714e62673faabbdce4825f6ab38c4f985714a795a7adb6fc67ce8f260d"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.13.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c71d1d22c66574bbba59640b9389c1df7acdd8d7f710a7b08ed5363e3c94ca7"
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
