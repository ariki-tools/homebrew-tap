class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.14.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "daedcb99422cbbb91679cc5126cb243d98432fb8f584951c8e9b6842ac8a1b25"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.14.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "a35a54d9aa95529ae03c5aa49e2de1118b23d89d26be0a1ddd26b1072b4d0298"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.14.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1fc5fa14852df18593afb5dabe8083e4bffbc44640e2c40da320065d69f51795"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.14.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "95f50a269213fabfd8d1121e26bd89045cb9eba14989823b89eb404e2361cb1d"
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
