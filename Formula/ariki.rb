class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.15.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "7dbcf596c8ed0e05946e6c78d9ce0b01138af64f24c4beded3183401a6f9d460"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.15.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "aea8667a2558631d9ca1d210d3e8225b49757ae04c729e73fa4a65aef1462e22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.15.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b9a17abbd4cd84e3733cbd2a7181bcb51217961288e69ee97fba6f74d4258262"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.15.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae72756056bb6e1e674272190b770bc29f700ca5663f482a7f33ab3c96960a2f"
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
