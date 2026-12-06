class Varve < Formula
  desc "Storage inventory and metadata record for S3, GCS, Azure, and filesystems"
  homepage "https://varve.io"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/varveio/varve/releases/download/v#{version}/varve_darwin_arm64.tar.gz"
      sha256 "13a0731cdffba88c8ac7211f3c6d2c9e54f3f770c63c6fca7345ea91f44e0f85"
    end

    on_intel do
      url "https://github.com/varveio/varve/releases/download/v#{version}/varve_darwin_amd64.tar.gz"
      sha256 "8897d429f471a372fef003ed2ddfdf1ef7182544f335aa2c63a09d645f2ca7ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/varveio/varve/releases/download/v#{version}/varve_linux_arm64.tar.gz"
      sha256 "141090b63ac7c390b5abd60229b46b62e766b703d82dc6acd486f1d162d93a08"
    end

    on_intel do
      url "https://github.com/varveio/varve/releases/download/v#{version}/varve_linux_amd64.tar.gz"
      sha256 "8c29d24801ca53d04b9409e735edb61609836e79648705fc7b46a7c948c387f7"
    end
  end

  livecheck do
    url "https://github.com/varveio/varve"
    strategy :github_latest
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
