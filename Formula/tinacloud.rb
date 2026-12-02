class Tinacloud < Formula
  desc "CLI tool to manage TinaCloud organizations and projects"
  homepage "https://github.com/tinacms/tinacloud-cli"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tinacms/tinacloud-cli/releases/download/v0.3.1/tinacloud-darwin-aarch64.tar.gz"
      sha256 "0f558c06fca5b6b5cbb78efc931b5d4d6d9f2684239fd70ee56b917f75c37f58"
    end

    on_intel do
      url "https://github.com/tinacms/tinacloud-cli/releases/download/v0.3.1/tinacloud-darwin-x86_64.tar.gz"
      sha256 "ebfb2db0e38c6833d1df8612b55c659eb7a43697e84c87791823e413c22cf578"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinacms/tinacloud-cli/releases/download/v0.3.1/tinacloud-linux-aarch64.tar.gz"
      sha256 "d7e1cea1763869df515a124aeb3e8591a4179542ee3e6e45fe324bc3b6913827"
    end

    on_intel do
      url "https://github.com/tinacms/tinacloud-cli/releases/download/v0.3.1/tinacloud-linux-x86_64.tar.gz"
      sha256 "17c2aee026f6b85130f08b4230bb7ca4d2851c50b7df49401d2b9525d8996059"
    end
  end

  def install
    bin.install "tinacloud"
    man1.install Dir["man/*.1"]
    generate_completions_from_executable(bin/"tinacloud", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tinacloud --version")
  end
end
