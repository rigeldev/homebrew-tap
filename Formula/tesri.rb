class Tesri < Formula
  desc "Check permissions and verify authorization policies locally"
  homepage "https://tesri.dev/"
  url "https://github.com/rigeldev/homebrew-tap/releases/download/tesri-v0.2.0/tesri-0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "63b8f6e0942b84cb2a79bbef6fa669444ac12485aba4dc9f3a84c53dd831b613"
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
    system bin/"tesri", "init", "demo"
    system bin/"tesri", "verify", "demo", "--min-coverage", "100"
    response = pipe_output("#{bin}/tesri smoke", %({"op":"status"}\n), 0)
    assert_equal 0, JSON.parse(response).fetch("checkpoint")
  end
end
