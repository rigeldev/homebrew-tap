class Tesri < Formula
  desc "Check permissions and verify authorization policies locally"
  homepage "https://tesri.dev/"
  url "https://github.com/rigeldev/homebrew-tap/releases/download/tesri-v0.1.0/tesri-0.1.0-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "2a95225af703b6823a2e56494fc38cb414122b3ae034bea0132b46c32b8e2636"
  license "Elastic-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "tesri"
    doc.install "LICENSE", "blood"
  end

  test do
    assert_equal "tesri #{version}", shell_output("#{bin}/tesri --version").strip
    assert_match "tesri verify", shell_output("#{bin}/tesri --help 2>&1")
    ENV["TESRI_DIR"] = testpath/"state"
    response = pipe_output("#{bin}/tesri smoke", %({"op":"status"}\n), 0)
    assert_equal 0, JSON.parse(response).fetch("checkpoint")
  end
end
