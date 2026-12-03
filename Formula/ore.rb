class Ore < Formula
  desc "Keyboard-first Git archaeology TUI"
  homepage "https://github.com/rsiota/ore"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rsiota/ore/releases/download/v0.1.0/ore_0.1.0_darwin_arm64.tar.gz"
      sha256 "b3f70e75b74e6a349d1753a0496b44e4e0a3f1bf2b980b9120cdd4af6921ab5f"
    else
      url "https://github.com/rsiota/ore/releases/download/v0.1.0/ore_0.1.0_darwin_x86_64.tar.gz"
      sha256 "4210148d4dedd3dd35080d1f10f0856b0180c56c984da2e83be8a3c0dd437eee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rsiota/ore/releases/download/v0.1.0/ore_0.1.0_linux_arm64.tar.gz"
      sha256 "a3d6e63eb677efa82de36d5c2c0a6efac16ef6201bf18ded651b401ef1cdbfd3"
    else
      url "https://github.com/rsiota/ore/releases/download/v0.1.0/ore_0.1.0_linux_x86_64.tar.gz"
      sha256 "16a6b93d149985330c1418bf185da2a7c248ac692236737e38aafc9a79b2e547"
    end
  end

  def install
    bin.install Dir["*/ore"].first || "ore"
  end

  test do
    assert_match "ore v#{version}", shell_output("#{bin}/ore --version")
  end
end
