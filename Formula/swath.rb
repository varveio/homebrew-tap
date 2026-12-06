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
      url "https://github.com/varveio/swath/releases/download/v0.5.0/swath-0.5.0-darwin-arm64.tar.gz"
      sha256 "34374e333812caf0083bec8566374e32309daf8b875545d35fbbf0e8d317bf55"
    end

    on_intel do
      url "https://github.com/varveio/swath/releases/download/v0.5.0/swath-0.5.0-darwin-amd64.tar.gz"
      sha256 "6838c18f13ab89d87a4441ece5856d8a31d50a3c9fa08022bddb6b3fe72a8ae4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/varveio/swath/releases/download/v0.5.0/swath-0.5.0-linux-arm64.tar.gz"
      sha256 "6ee2e60f7cb670160234d7b7910d75964cc545834ea86fde1ac03701c97fdcd2"
    end

    on_intel do
      url "https://github.com/varveio/swath/releases/download/v0.5.0/swath-0.5.0-linux-amd64.tar.gz"
      sha256 "d07eea0275ef9c68b0fc243b7ffa22b3bc2b416be500f8d8ce4226088111a835"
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
