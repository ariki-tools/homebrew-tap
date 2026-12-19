class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.6.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "8120401a36a9f0d319c7e3aa0ee4e7ba874058617ce336841e4a7c39e0cc854f"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.6.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "9f3e3e167c9b9baed746349089afa84f16a4c2750143f51c68bf2d63b28180c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.6.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32a9d43fe4dd3a874e5e1278e06b3e45c70eccb65f3982d42c01eda7291d4b30"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.6.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1642fff44de522fef39b493b5bc6502724e27940c45a0c8274d8919779254a21"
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
