class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.23.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.23.1/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "2ea6e0be6af4287fa0447a1d5db4638fd5ada2ea3a74812d95c9c18240c0151c"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.23.1/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "0ee5b3d02153323dde1a4d097a63d2ae40eb14a9438a39f39fb823a506d42f9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.23.1/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e261c865987d475f47e719c470e5526c346314a463bba90edb74fc998b766e66"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.23.1/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70b32f4a48459378482eabdf2962d5994a5a857224b714fa44beeb2b16206059"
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
