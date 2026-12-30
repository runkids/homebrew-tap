class Figlens < Formula
  desc "Figma screens for coding agents, with no Figma app, login or API limit"
  homepage "https://figlens.runkids.cc"
  version "0.15.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runkids/figlens/releases/download/v0.15.0/figlens-0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "026c6da0518eaadb628c9d80753431f3519caf62a0e7760d3655756d06548dfd"
    else
      url "https://github.com/runkids/figlens/releases/download/v0.15.0/figlens-0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "b0b627d1b016cd0d501611c11469ee2dc7a064e61b244522b0ec4b84ba13a1ac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runkids/figlens/releases/download/v0.15.0/figlens-0.15.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "356f6116868e0cbfe6a31d35312c1959ec3e7cd521f23b1b6f01dc15a1178442"
    else
      url "https://github.com/runkids/figlens/releases/download/v0.15.0/figlens-0.15.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e04666206f612ea82a3ce4db0abf2a48b3c82838cb65dc1dc5c1496277a3944e"
    end
  end

  def install
    bin.install "figlens", "figlens-embed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/figlens --version")
    assert_match version.to_s, shell_output("#{bin}/figlens-embed --version")
  end
end
