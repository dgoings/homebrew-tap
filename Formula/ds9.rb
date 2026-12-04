# typed: strict
# frozen_string_literal: true

# Homebrew formula for DS9, rendered by scripts/render-formula from packaging/ds9.rb.tmpl in dgoings/ds9.
class Ds9 < Formula
  desc "Run coding agents in Docker sandboxes on your Mac or in Docker's cloud"
  homepage "https://github.com/dgoings/ds9"
  url "https://github.com/dgoings/ds9/releases/download/v0.1.1/ds9-0.1.1.tar.gz"
  sha256 "2bc243b22e2f5e6a5a12428942b8e4cd4e48dcf21ab138975950a0b9b16c9ba6"
  license "FSL-1.1-MIT"

  depends_on :macos
  depends_on "node"

  def install
    # The source runs as it is on Homebrew's node: nothing is compiled.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/ds9"
  end

  def caveats
    <<~EOS
      DS9 runs its sandboxes with Docker's sbx, a cask that this formula
      can't depend on. Install it, then set up your accounts:
        brew install docker/tap/sbx
        ds9 setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ds9 version")
  end
end
