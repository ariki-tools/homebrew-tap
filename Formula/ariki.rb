class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.25.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.25.1/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "9a9a2bb8b1820f869b4715ddaa5898aa3abbbb3390ac9d57cb25d607406d6797"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.25.1/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "8ea9d285a46b0f480c750349addb65e82c0a397d0644986b211f210245e41e11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.25.1/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d292fd283790456b785c98f9887ce91c1b01ac96b67ec0c574fae3486c2d878c"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.25.1/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc1e83391dc4d4fce6dfee53518a9327671a3d6e79176f5e2ba3e1ca41ad239b"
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
