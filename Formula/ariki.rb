class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.22.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "3ba379b4944e568c7e8682b97543deace14e241c266aacf1ca5a1fb91a98ccef"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.22.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "aa23c5b7e38c6a57e071f0c90f4f2e181694a7506dd4d34f80c3b8e501b82fcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.22.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b21c345e187ac8b811e2f854a516f8f1feeb7ed9c300b097d52f988f53eac71"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.22.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "21357c70c632201db482bbf5cc92ee880fb0e49b373cd6fbce904c54eaba7f0a"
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
