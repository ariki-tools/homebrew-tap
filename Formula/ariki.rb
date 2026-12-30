class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.21.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "6e402cbe771225d05f841bed132b7ba356db8a0e6d3369c7b3d1ad22ea04ca53"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.21.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "360723dec35960a89d1304659553d2f0a2c3cd3cda002a5117cc019ac9c03743"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.21.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8aed078e660e0b58012f3f765614292926ad1e6b231142297b1a686ffbcbfdb8"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.21.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "104002ec35146f6f622338ddb1e1698470eee8f4323cec37d150529b235d4b4a"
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
