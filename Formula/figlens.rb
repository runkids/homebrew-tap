class Figlens < Formula
  desc "Figma screens for coding agents, with no Figma app, login or API limit"
  homepage "https://figlens.runkids.cc"
  version "0.15.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runkids/figlens/releases/download/v0.15.1/figlens-0.15.1-aarch64-apple-darwin.tar.gz"
      sha256 "d062218f9a3c47944f2ffd0aa7abe1e29bb29706ab513b6c0e45c1f155ab0329"
    else
      url "https://github.com/runkids/figlens/releases/download/v0.15.1/figlens-0.15.1-x86_64-apple-darwin.tar.gz"
      sha256 "460580417c5fc09c6a5238eccdfb6421f34376f3d71b0a8cd6f07832e4ef304e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runkids/figlens/releases/download/v0.15.1/figlens-0.15.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "083206d16c7a2cb27aa6be05531fb49bb761043a7d65139851b8e32c986c4e51"
    else
      url "https://github.com/runkids/figlens/releases/download/v0.15.1/figlens-0.15.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba121c503a64138f2cedd5557e834d67868d1696d83352710ff6a012a6e82847"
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
