class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.4.1/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "5dd33cc30bd3006abf52aafbac2508c21cfe629bdbac856d78037ec016bc1b7a"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.4.1/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "55095453f28ef1f44e19561b4d88c7d21c573b2ef3e0590e19be7e6cb931bb30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.4.1/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a4b6621690f2201cc29ec9c3f87230f149cfde4788b874aa837f1082a4e98f5"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.4.1/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5defdbfde17d345db297487cceaa8bc69dbadff42524a2ba71a037b96ac382d"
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
