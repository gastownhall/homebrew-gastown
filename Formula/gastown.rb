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
      sha256 "7b7a7629f73350e2bb0dfa9c5a2828172d8cc440e3f9a8821477f278e19b10b8"
    else
      url "https://github.com/gastownhall/gastown/releases/download/v1.0.1/gastown_1.0.1_darwin_amd64.tar.gz"
      sha256 "109c923677aa774f500d67c515bc4b9cf278b5e8dbf7b622290fb8879bf13ef5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gastown/releases/download/v1.0.1/gastown_1.0.1_linux_arm64.tar.gz"
      sha256 "eb08e49871f0030d9cbed742cd0005574035d3b8a150951130597cbc756683cb"
    else
      url "https://github.com/gastownhall/gastown/releases/download/v1.0.1/gastown_1.0.1_linux_amd64.tar.gz"
      sha256 "929b2d73586a4037eb71e00ffed3d62c3e2c4dece2163c63c2a9310ad6889ba5"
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
