class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.29.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "7521c36eb29130be435e6edac594d5b5a3bc0884036223a836739bf39c361d92"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.29.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "2e243f042724f609e0579fb96fe2997265aedc9e895252fa91cab42d24ae045e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.29.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "27352fd6435ad3594bd610ea5f8668b77e8446bb7f6c8eb6533048587940ec3d"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.29.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7500ef7e18893e1cb284e800792b7549793100776dd442c4abfad9d72c89dd88"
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
