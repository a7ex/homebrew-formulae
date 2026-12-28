class XcresultparserAT301 < Formula
  desc "Parse .xcresult files and print summary in different formats"
  homepage "https://github.com/a7ex/xcresultparser"
  url "https://github.com/a7ex/xcresultparser/archive/refs/tags/3.0.1.tar.gz"
  sha256 "e8b3e7492f74eaacd062bd18f98b928244981d236c37d536954b5ae33887da48"
  license "MIT"

  depends_on xcode: ["26.2", :build]
  depends_on macos: :sequoia

  def install
    system "make", "install", "prefix=#{prefix}"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xcresultparser --version")
  end
end
