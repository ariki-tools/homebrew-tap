class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.27.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.27.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "662e3addd471ccb5358ae8adf2a504c44dd640255a09309ac632a737bb2d4261"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.27.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "7a25d7a1515aea120da02806720fc12f078f1fa5ef4719b73531edaa33cce790"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.27.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5dda7e0a759857cc4a10ec2b9138745c9c9c59e5a9db2e3d6d08c70380fcdcb3"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.27.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d385b3e7c9476a744046d8107bca007461c3855da1ddaa5872257785e7b605dd"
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
