class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.19.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.19.1/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "ec44f8eb9458b5cdbe5b443aa2b2e82250f8ea3ad06b3c0208b4f13229e675e7"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.19.1/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "eb2457e6c047c5ed987ae95e9fd393936338c7cf2c6e46054f78eef4cd159014"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.19.1/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1bec6d958f29942b206670d13bd6d9c282ecb1764dd94b7cb64a2c2998a2cd41"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.19.1/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22a5517a68f1620a9eaa890bfaec8920a13ae904505558342456f27666a8ff0b"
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
