class Purl < Formula
  desc "Modern Perl-like text processing for files and standard input"
  homepage "https://github.com/catatsuy/purl"
  version "0.2.12"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.arm?
    # renovate: datasource=custom.purl-darwin-arm64 depName=catatsuy/purl asset=purl-darwin-arm64.tar.gz
    url "https://github.com/catatsuy/purl/releases/download/v0.2.12/purl-darwin-arm64.tar.gz"
    sha256 "433d65f2962de0d3b1cd360749e0b8136a4508b85489b7f5e5c0b9e7efc68922"
  else
    # renovate: datasource=custom.purl-darwin-amd64 depName=catatsuy/purl asset=purl-darwin-amd64.tar.gz
    url "https://github.com/catatsuy/purl/releases/download/v0.2.12/purl-darwin-amd64.tar.gz"
    sha256 "9c9d41c6f68304275a8540ec4d7db64600debff467c4fe2614c030f7851e569d"
  end

  def install
    bin.install "purl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purl -version 2>&1")
  end
end
