class FindsimulatorAT050 < Formula
  desc "Compute 'destination' for xcodebuild command line tool to build Xcode projects."
  homepage "https://github.com/a7ex/findsimulator"
  version "0.5.0"
  url "https://github.com/a7ex/findsimulator/archive/0.5.0.tar.gz"
  sha256 "96ed76b308e0e07bc8d9bf0e5455ddc7aa49e5063685d456486b941ba487c64d"
  license "MIT"

  depends_on xcode: ["10.0", :build]

  def install
    system "make", "install", "prefix=#{prefix}"
  end

  test do
    output = shell_output("#{bin}/findsimulator -h")
    assert output.start_with?("OVERVIEW: Interface to simctl in order to get suitable strings for destinations for the xcodebuild command."), "Expected output to start with 'OVERVIEW: Interface to simctl in order to get suitable strings for destinations for the xcodebuild command.', but got: #{output}"
  end

end
