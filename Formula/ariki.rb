class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.17.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "b23d67da06c7bf01fb20e9ef597e02d4004a06acda47c43f17f38c523e9c3336"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.17.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "1a4277e2c88c5eb409c04ea68280a03db50a9d15573b52afd2bc5620b7608d21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.17.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "19bf93702b3d04d4f4a4f8625bb08b811df8a42c4b7e6364b2d52be79b690ed5"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.17.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "47b196412d2307ca817e36a44d1d6947308021becc4c392d3be710d572b214a7"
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
