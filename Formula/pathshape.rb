class Pathshape < Formula
  desc "Summarize large path listings into a few layout patterns"
  homepage "https://varve.io/pathshape"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/varveio/pathshape/releases/download/v0.2.1/pathshape_darwin_arm64.tar.gz"
      sha256 "e03dc403861b7bd5aaffb7397d382e0974692e8877451daf05fdd385bd21129c"
    end

    on_intel do
      url "https://github.com/varveio/pathshape/releases/download/v0.2.1/pathshape_darwin_amd64.tar.gz"
      sha256 "49912424437f5562576ac6e9e37388400e6b5877ffb95d6aaaedb6cbb96ae40d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/varveio/pathshape/releases/download/v0.2.1/pathshape_linux_arm64.tar.gz"
      sha256 "607a99d26a014956e5b695d6be3cb27ad3d55435b46d1876fda256b2d2bc6a7a"
    end

    on_intel do
      url "https://github.com/varveio/pathshape/releases/download/v0.2.1/pathshape_linux_amd64.tar.gz"
      sha256 "0eec81878ae14a2d70556808643803071360b1dbfad7b1a09504933147689e4a"
    end
  end

  def install
    bin.install "pathshape"
    prefix.install "THIRD_PARTY_NOTICES"
  end

  test do
    assert_match "pathshape v#{version}", shell_output("#{bin}/pathshape --version")

    (testpath/"tree/runs/part-0001.parquet").write "aaaa"
    (testpath/"tree/runs/part-0002.parquet").write "bbbb"
    (testpath/"tree/runs/part-0003.parquet").write "cccc"
    (testpath/"tree/runs/part-0004.parquet").write "dddd"
    (testpath/"tree/README.md").write "hi"
    summary = JSON.parse(shell_output("#{bin}/pathshape --json #{testpath}/tree"))
    assert_equal 5, summary.dig("descriptive_totals", "file_count")
    assert_equal 18, summary.dig("descriptive_totals", "size_bytes")
    assert_equal 1, summary.dig("outside", "measure", "file_count")
    assert_equal 1, summary["top"].length
  end
end
