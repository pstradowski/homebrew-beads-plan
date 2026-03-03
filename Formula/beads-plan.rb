class BeadsPlan < Formula
  desc "Convert OpenSpec task plans into executable beads workflows"
  homepage "https://github.com/pstradowski/beads-plan"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pstradowski/beads-plan/releases/download/v0.1.0/beads-plan_0.1.0_darwin_arm64.tar.gz"
      sha256 "PLACEHOLDER"
    end
    on_intel do
      url "https://github.com/pstradowski/beads-plan/releases/download/v0.1.0/beads-plan_0.1.0_darwin_amd64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pstradowski/beads-plan/releases/download/v0.1.0/beads-plan_0.1.0_linux_arm64.tar.gz"
      sha256 "PLACEHOLDER"
    end
    on_intel do
      url "https://github.com/pstradowski/beads-plan/releases/download/v0.1.0/beads-plan_0.1.0_linux_amd64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  depends_on "steveyegge/beads/bd"

  def install
    bin.install "beads-plan"
  end

  test do
    assert_match "beads-plan", shell_output("#{bin}/beads-plan --help")
  end
end
