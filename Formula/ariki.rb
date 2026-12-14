class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.4.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "d4db056fb50f129fa8552c0741af829dedfdcdce439d6c727a713bd773e6b842"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.4.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "577c2318d610053e6f2a5e5935b9e98835a80dfea342e1e2ab7ba54e016f8cb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.4.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9108758f90851722a6fc000d59a3dc80eb9ebc23b0e4032bdad23e8855becfba"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.4.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "051a4f2ce7809060b3a7cafe2c427f66a1a7d1133b6ab1e1d024831287765eac"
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
