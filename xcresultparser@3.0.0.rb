class XcresultparserAT300 < Formula
  desc "Parse .xcresult files and print summary in different formats"
  homepage "https://github.com/a7ex/xcresultparser"
  url "https://github.com/a7ex/xcresultparser/archive/refs/tags/3.0.0.tar.gz"
  sha256 "bd68629dddbbd71da01be69266bed0987eac973d1f2b497349282fa89b7b96c3"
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
