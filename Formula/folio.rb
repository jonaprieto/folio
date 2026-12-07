class Folio < Formula
  include Language::Python::Shebang

  desc "Find and download books and papers from the terminal or an AI agent"
  homepage "https://github.com/jonaprieto/folio"
  url "https://github.com/jonaprieto/folio/archive/refs/tags/v0.4.2.tar.gz"
  sha256 "9f8ba3885573d1a8c33e123dd721e60b165398b74d116c36e77291ed51c49275"
  license "MIT"
  head "https://github.com/jonaprieto/folio.git", branch: "main"

  depends_on "python@3.13"

  def install
    rewrite_shebang detected_python_shebang, "folio"
    bin.install "folio"
  end

  test do
    assert_equal "ok", shell_output("#{bin}/folio selftest").strip
  end
end
