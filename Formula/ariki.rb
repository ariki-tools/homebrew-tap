class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "33d0b287d4f4e8de5f43e5991b3b7bc1401516afbf200ee9519801839c28ba8a"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "308033ed7689e616c628c2bbc1ce80c57c095d96633d952b391979ca19ade958"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fdd602608315c8cccad04b25e55743fda07d8cc45c826bc09a1fb50c7a1f1d40"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.7.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6bc112b4d8e4579a8a325a31ab1e611a4f5cd26976cd3e9266d612cecad95d67"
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
