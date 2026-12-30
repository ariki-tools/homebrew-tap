class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.23.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "d1717ad8419f2506b894d62ea00186dc576a810aaaa123a9a7382504f2b11c76"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.23.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "e1b8fabfab01f7339de2971cf30a954d0fe815d579684cb186dcc77c2c6fac41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.23.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c56694a085fd484d3a853be054b22a1e1b67bbb6a2154b3ebf7943e1bc13505a"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.23.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12b94fb375be4df6b96e5088f01a5234ea5b7ce1248059b8830275c793be0fe2"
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
