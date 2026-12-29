class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.15.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.15.1/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "688116aaf952febf0929f30190215192df9a1af3fcfc02db379269557a1f664b"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.15.1/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "25064cdcc6710e557a78e86004cc577945fca15de2bf19bdd255838089e29935"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.15.1/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63738092d4591abab46973e6c9fcc9d5c1363b1ea46521b8b67126a0a6d39daf"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.15.1/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be7a9854a1ea51e4e4767c5a8120dec846ca9fbb4c65f83798aa375603b39077"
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
