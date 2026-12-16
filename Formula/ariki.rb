class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.5.1/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "324936f560d3c0a168cc350db3fb6d8b6a386a99980f199bba7cf1100be14108"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.5.1/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "2a2373fe270e2ab53e833a2265c0427c9f901e3cf528ce79b0b68fd4740d5c5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.5.1/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0bc52bf3699bf7e872efd6f4b7f6fff3e70d122250a214ef8852c94c8af5dda"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.5.1/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d20c8d225612e1a36692ee1d079ca7fc751c6e83372e30acb38ddb26b0d65bba"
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
