class Ariki < Formula
  desc "Quality gates, guardrails and observability for coding agents"
  homepage "https://ariki.tools"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.5.2/ariki-aarch64-apple-darwin.tar.gz"
      sha256 "d21364d9630df10a56bb3cd698a707465d44a34ef16a0a9e61b89a969d91d421"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.5.2/ariki-x86_64-apple-darwin.tar.gz"
      sha256 "f2c3d1b0fa0c3ea384f73d4b22adb0f088c27fccc9f504f361b4d81e717f4d7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.5.2/ariki-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea5f4e7b7043f538078233337b4e7c6494e0e4e769b312197adfa609cdc88d8d"
    end
    on_intel do
      url "https://github.com/ariki-tools/ariki/releases/download/v0.5.2/ariki-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65d2e3c05d729000f5077a85f74c654e10cd50e584e059af66f4d36d472d89ec"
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
