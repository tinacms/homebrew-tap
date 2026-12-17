class Tinacloud < Formula
  desc "CLI tool to manage TinaCloud organizations and projects"
  homepage "https://github.com/tinacms/tinacloud-cli"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tinacms/tinacloud-cli/releases/download/v0.4.0/tinacloud-darwin-aarch64.tar.gz"
      sha256 "5cf62b3f1c05268f490da799893408925113b5807412168ad64506142dc7f3b9"
    end

    on_intel do
      url "https://github.com/tinacms/tinacloud-cli/releases/download/v0.4.0/tinacloud-darwin-x86_64.tar.gz"
      sha256 "4c141e431755f9a9757e9f9d155c5d1bf2f6521d008f83666073cf60ff912efa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tinacms/tinacloud-cli/releases/download/v0.4.0/tinacloud-linux-aarch64.tar.gz"
      sha256 "618c23c9ce3fd1e3dc81dfc11aeba378344a70134e32c0c7d78eb9dcdd74aa02"
    end

    on_intel do
      url "https://github.com/tinacms/tinacloud-cli/releases/download/v0.4.0/tinacloud-linux-x86_64.tar.gz"
      sha256 "e826fdb59b66de4bb6582783eaa6d4a554a9b4d7638c3a0b16448643b6278173"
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
