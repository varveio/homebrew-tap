class Varve < Formula
  desc "Storage inventory and metadata record for S3, GCS, Azure, and filesystems"
  homepage "https://varve.io"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/varveio/varve/releases/download/v0.2.0/varve_darwin_arm64.tar.gz"
      sha256 "82eb141b6f0054482edaed45624af2088016ef8206c6e8f99e90a07182240bcb"
    end

    on_intel do
      url "https://github.com/varveio/varve/releases/download/v0.2.0/varve_darwin_amd64.tar.gz"
      sha256 "62a856ee9d90a9f85692f05e8abe6fe2a6c62df00cbd2e28f1f0119c0f3e7088"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/varveio/varve/releases/download/v0.2.0/varve_linux_arm64.tar.gz"
      sha256 "22200c1fcdf8018c17e442ce8d7041dd8c27096d9f8a3df3a90cf8ab4639b94d"
    end

    on_intel do
      url "https://github.com/varveio/varve/releases/download/v0.2.0/varve_linux_amd64.tar.gz"
      sha256 "1b3aa3960f1270d29c183b61f0bb6605cc17c89e3d234addeb4ffcf9384006ab"
    end
  end

  def install
    bin.install "varve"
    prefix.install "THIRD_PARTY_NOTICES"
    generate_completions_from_executable(bin/"varve", "completion")
  end

  test do
    assert_match "varve v#{version}", shell_output("#{bin}/varve version")
    assert_match "#compdef varve", (zsh_completion/"_varve").read

    ENV["VARVE_HOME"] = testpath/"varve-home"
    assert_match "Record contains 0 Filesystems, 0 Buckets, 0 registered paths",
      shell_output("#{bin}/varve status")
  end
end
