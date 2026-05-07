# typed: false
# frozen_string_literal: true

class Gastown < Formula
  desc "Multi-agent workspace manager"
  homepage "https://github.com/gastownhall/gastown"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gastown/releases/download/v1.1.0/gastown_1.1.0_darwin_arm64.tar.gz"
      sha256 "872b116ea360c9203943391d182df4e6cc03f4be6b1591ee8e5eff5239ab67f3"
    else
      url "https://github.com/gastownhall/gastown/releases/download/v1.1.0/gastown_1.1.0_darwin_amd64.tar.gz"
      sha256 "d538647a991ea98a1ceae8c2e464ed11c0649e32e75e2963ea0c096dba931a43"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gastown/releases/download/v1.1.0/gastown_1.1.0_linux_arm64.tar.gz"
      sha256 "8e08c4778da3b0387e82dc6195f10f1034a6eb66b036cfc2853f838a48cc277a"
    else
      url "https://github.com/gastownhall/gastown/releases/download/v1.1.0/gastown_1.1.0_linux_amd64.tar.gz"
      sha256 "f3e75d9d4d5f5d93e2cc9a7a7312d5d6ad05e748783c1af7b0474d9a1e86c8fe"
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
