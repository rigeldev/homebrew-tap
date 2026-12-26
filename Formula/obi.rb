class Obi < Formula
  desc "Run the Obi application platform locally"
  homepage "https://obi.tech"
  version "0.1.0"
  license :cannot_represent

  depends_on :macos
  depends_on arch: :arm64

  url "https://downloads.obi.tech/cli/v0.1.0/obi-0.1.0-macos-arm64.tar.gz"
  sha256 "050644da34fd00f46d2088144cf67da970d1c80432176ba6534102863b19de72"

  def install
    bin.install "obi"
    doc.install "wasmtime-LICENSE"
  end

  test do
    assert_match "Usage: obi", shell_output("#{bin}/obi --help 2>&1")
  end
end
