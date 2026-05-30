# typed: false
# frozen_string_literal: true

class Gastown < Formula
  desc "Multi-agent workspace manager"
  homepage "https://github.com/gastownhall/gastown"
  version "1.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gastown/releases/download/v1.2.0/gastown_1.2.0_darwin_arm64.tar.gz"
      sha256 "c31fbbe6014befccf8ae464124288c087e2e7a600abae732c463b13dce37a951"
    else
      url "https://github.com/gastownhall/gastown/releases/download/v1.2.0/gastown_1.2.0_darwin_amd64.tar.gz"
      sha256 "5c7049503f3bbd777d338e50fe9682279813684f84d2dbea215dabe75526c419"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gastown/releases/download/v1.2.0/gastown_1.2.0_linux_arm64.tar.gz"
      sha256 "0386f14534d57434f34b8cf23f99043e4d826704ea09832d62fa1510b4bfd359"
    else
      url "https://github.com/gastownhall/gastown/releases/download/v1.2.0/gastown_1.2.0_linux_amd64.tar.gz"
      sha256 "952e5375c451b9e56e1e7e8ade2348562c5f2e495cf01c7e430b5a55fe2f0e63"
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
