# typed: strict
# frozen_string_literal: true

# Homebrew formula for Workbook.
class Workbook < Formula
  desc "Repository-native project tracker for humans and coding agents"
  homepage "https://github.com/dgoings/workbook"

  on_macos do
    on_arm do
      url "https://github.com/dgoings/workbook/releases/download/v0.7.1/workbook_0.7.1_darwin_arm64.tar.gz"
      sha256 "fec0372a03e0e9df40a18e26ee759fed9492686931b72f63c6873821c9033735"
    end

    on_intel do
      url "https://github.com/dgoings/workbook/releases/download/v0.7.1/workbook_0.7.1_darwin_amd64.tar.gz"
      sha256 "f68ded8583e358a46a0d28d8f1300406b9ea0bebf28fab80a91415819d0c6208"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dgoings/workbook/releases/download/v0.7.1/workbook_0.7.1_linux_arm64.tar.gz"
      sha256 "1dc78d77afacf2f8e05f0590dca5db6668e6d61bf4d430552fcbdd533baab503"
    end

    on_intel do
      url "https://github.com/dgoings/workbook/releases/download/v0.7.1/workbook_0.7.1_linux_amd64.tar.gz"
      sha256 "5a1703aeca80e5653740c8baf1f66122c4de5b68353d49ee5d2086edcec494b2"
    end
  end

  def install
    bin.install "workbook"
    # The scripts are generated from the command schema, so they are built from
    # the binary being installed rather than shipped in the archive and left to
    # drift from the version they complete.
    generate_completions_from_executable(bin/"workbook", "completion")
  end

  def caveats
    <<~CAVEATS
      Workbook generates agent documentation per project, so upgrading this
      formula cannot refresh the projects on your machine.

      Run "workbook setup" in each project that uses Workbook to refresh its
      managed documentation, and "workbook docs status" to check whether a
      project is current.
    CAVEATS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/workbook version")
  end
end
