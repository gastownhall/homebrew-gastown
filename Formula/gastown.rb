# typed: false
# frozen_string_literal: true

class Gastown < Formula
  desc "Multi-agent workspace manager"
  homepage "https://github.com/gastownhall/gastown"
  version "1.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gastown/releases/download/v1.2.1/gastown_1.2.1_darwin_arm64.tar.gz"
      sha256 "03cd4dc54939190a90b711d01c7c7ae7483337d5353e51da6005848f20e9355e"
    else
      url "https://github.com/gastownhall/gastown/releases/download/v1.2.1/gastown_1.2.1_darwin_amd64.tar.gz"
      sha256 "b6901dab8c069f451c9a1d27e5bc0f58412c9860ec96aca5b1935edeb09ad75b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gastown/releases/download/v1.2.1/gastown_1.2.1_linux_arm64.tar.gz"
      sha256 "955066db97c1782935bf6413fd5ad9dc3c699a76a5b38eb34c0f192484a240d4"
    else
      url "https://github.com/gastownhall/gastown/releases/download/v1.2.1/gastown_1.2.1_linux_amd64.tar.gz"
      sha256 "cc81f0a55c1f30986759ec8a924e232316c1532900d61af241965ebc0127eb05"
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
