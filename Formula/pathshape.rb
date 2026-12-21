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
      url "https://github.com/varveio/pathshape/releases/download/v0.2.0/pathshape_darwin_arm64.tar.gz"
      sha256 "c362637aed07eb9dd1902fb4424d473672b9ef12fd28c79aae741412469bbec9"
    end

    on_intel do
      url "https://github.com/varveio/pathshape/releases/download/v0.2.0/pathshape_darwin_amd64.tar.gz"
      sha256 "77c1afe5bbf3d013a8b18bc95ee9ee6e07798b38b87682c1c7ee7c67642dc9a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/varveio/pathshape/releases/download/v0.2.0/pathshape_linux_arm64.tar.gz"
      sha256 "a001a2045d494c406d152a3cd7353ae8e3366288fcb92f1f634618a0d868c095"
    end

    on_intel do
      url "https://github.com/varveio/pathshape/releases/download/v0.2.0/pathshape_linux_amd64.tar.gz"
      sha256 "f66f0290ba444e003f6ba84dc852272a4bb418610d5c7e72e64a6a5c0c539392"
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
