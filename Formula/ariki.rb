class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.12.0/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "5984d54d32e7395ab00f7af407b0b9ce1c97d0e57b948a334ef07c7c62976f07"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.12.0/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "8cb5ddf310e460d734e67b188fd4e16d4c4aeea307ee4ead6e850d85275f72ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.12.0/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c4a388c9c634d0354b1db11ce3bdb01f6799f47696ccb568f5dd0d1bcc14301"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.12.0/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a72bf590991c63aaef7b1d2adce9e655b48bb4bfa6ef4aabd5bce4f5dbe552b"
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
