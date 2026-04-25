# typed: false
# frozen_string_literal: true

class Gastown < Formula
  desc "Multi-agent workspace manager"
  homepage "https://github.com/gastownhall/gastown"
  version "1.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gastown/releases/download/v1.0.1/gastown_1.0.1_darwin_arm64.tar.gz"
      sha256 "3c2424b8610b18c9e0cd85cd18d7c0eceee7dfb4a12f69c78a352da5f189ba75"
    else
      url "https://github.com/gastownhall/gastown/releases/download/v1.0.1/gastown_1.0.1_darwin_amd64.tar.gz"
      sha256 "bbec5e516b7ec2ec8b7c6a2b19ad1cf7632b5e717018264ce20d744f5aa02a42"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gastown/releases/download/v1.0.1/gastown_1.0.1_linux_arm64.tar.gz"
      sha256 "bded0e77679991327a5178dd356f7373ff2c2eacee3c340deec269ac96596e5a"
    else
      url "https://github.com/gastownhall/gastown/releases/download/v1.0.1/gastown_1.0.1_linux_amd64.tar.gz"
      sha256 "5db205c3747b6d999b2b07183658d13f4a6b750dace411f3553d395cd6a7c56c"
    end
  end

  depends_on "beads"
  depends_on "dolt"
  depends_on "git"
  depends_on "tmux"

  def install
    bin.install "gt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gt version")
  end
end
