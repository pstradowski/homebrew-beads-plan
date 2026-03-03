class BeadsPlan < Formula
  desc "Convert OpenSpec task plans into executable beads workflows"
  homepage "https://github.com/pstradowski/beads-plan"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pstradowski/beads-plan/releases/download/v0.1.0/beads-plan_0.1.0_darwin_arm64.tar.gz"
      sha256 "e6b4e14c6588e0cfc37a591a148b8c6dc372fb41f9df06e20db5c9681fa9b8c3"
    end
    on_intel do
      url "https://github.com/pstradowski/beads-plan/releases/download/v0.1.0/beads-plan_0.1.0_darwin_amd64.tar.gz"
      sha256 "43b0f9e9ad66c3d8df81d44e49b41f8a19334415b640f80dabbbd3effdfd1f12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pstradowski/beads-plan/releases/download/v0.1.0/beads-plan_0.1.0_linux_arm64.tar.gz"
      sha256 "68a2cfd2d71c7c86aa42664cfca63e89fe1c1d5ccb0bd161407887a8cb450f9f"
    end
    on_intel do
      url "https://github.com/pstradowski/beads-plan/releases/download/v0.1.0/beads-plan_0.1.0_linux_amd64.tar.gz"
      sha256 "c84400a877b1e7f8ce7a77f3833d512146ff613ed852a559f5dbaf788dd714d4"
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
