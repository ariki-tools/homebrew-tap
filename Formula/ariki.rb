class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.26.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "2221cc313a357894ca802066924655473e44acd8d554e114b28e995f106235db"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.26.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "52b09013052aa01c18674545171ffe183e785269355acf6600fe2866642aff7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.26.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2269396abcfdb6ac2a80d01bf61c4ceb547c6fcf4ffdf2487ec5c7d06064dbc8"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.26.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34b1497cd55acf29d4ed868ef900ecfd83236d0b3619b9e7302df97adeecc717"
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
