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
      url "https://github.com/varveio/varve/releases/download/v0.3.0/varve_darwin_arm64.tar.gz"
      sha256 "19aa0bb4d9175486c0435cf71f4d0799324c2c9592748c391052020c878df3c9"
    end

    on_intel do
      url "https://github.com/varveio/varve/releases/download/v0.3.0/varve_darwin_amd64.tar.gz"
      sha256 "84afd57433e1c5baf44760d7b654dc704cd2e4e96e5d44f10ebc5aa021346020"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/varveio/varve/releases/download/v0.3.0/varve_linux_arm64.tar.gz"
      sha256 "c5aa3d1bfaf43ae97f18c07f995cb78f3467d7c94c0c412fbd583ead70832ecc"
    end

    on_intel do
      url "https://github.com/varveio/varve/releases/download/v0.3.0/varve_linux_amd64.tar.gz"
      sha256 "bacd05c598958a8008ec7dd6eabb89deee6b34fc8ecda1fd309750c8a3d96e8c"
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
