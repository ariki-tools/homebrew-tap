class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.1/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "4242354e9a8430e9187025f7746655e723b50353a26c78823c36c371d6155004"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.1/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "85d3a969e1c27dad4f999c01460b25bb1e85e0f4eaf095f9b714a18033b73eec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.1/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bd48ffe8c3cd14b0fb5161c5fcae07b30ca902c07c63a1de0ebc4f5ee94a14b3"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.1/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3e296134fe029b0091e997cef4b407662c06a5442870ee06b631cdbf3253e9f"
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
