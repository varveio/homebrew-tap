class Swath < Formula
  desc "Parallel listing and inventory of object stores and filesystems"
  homepage "https://varve.io/swath"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/varveio/swath/releases/download/v0.6.0/swath_darwin_arm64.tar.gz"
      sha256 "b1aeb0942384c28af4da51019fbfa893fb9bd7c95c79b27cef75bb5793a6615f"
    end

    on_intel do
      url "https://github.com/varveio/swath/releases/download/v0.6.0/swath_darwin_amd64.tar.gz"
      sha256 "5c4470f3c05c5a8a2df175e92394cdbfd80e9c3f4b948431c79ce7ba2dc5d767"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/varveio/swath/releases/download/v0.6.0/swath_linux_arm64.tar.gz"
      sha256 "63ecbd0d50cde4429a37d545a10dca5ee7fefec59338f128337aceef828cd5a1"
    end

    on_intel do
      url "https://github.com/varveio/swath/releases/download/v0.6.0/swath_linux_amd64.tar.gz"
      sha256 "6d824dc1a9d590191d50138a5f1b0accc90fca0311a70a4410dc3a68b30649f1"
    end
  end

  def install
    bin.install "swath"
    prefix.install "THIRD_PARTY_NOTICES"
    generate_completions_from_executable(bin/"swath", "completion")
  end

  test do
    assert_match "swath #{version}", shell_output("#{bin}/swath --version")
    assert_match "#compdef swath", (zsh_completion/"_swath").read

    (testpath/"tree/a/x").write "hello"
    (testpath/"tree/y").write "swath!"
    total = JSON.parse(shell_output("#{bin}/swath du #{testpath}/tree --format jsonl").lines.first)
    assert_equal "total", total["row_type"]
    assert_equal 2, total["objects"]
    assert_equal 11, total["size"]
  end
end
