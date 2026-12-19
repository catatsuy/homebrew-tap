class Bento < Formula
  desc "AI-assisted CLI for git workflows, translation, and repository dumps"
  homepage "https://github.com/catatsuy/bento"
  version "0.3.9"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.arm?
    # renovate: datasource=custom.bento-darwin-arm64 depName=catatsuy/bento asset=bento-darwin-arm64.tar.gz
    url "https://github.com/catatsuy/bento/releases/download/v0.3.9/bento-darwin-arm64.tar.gz"
    sha256 "30ecf492fbe15c86d4e5b5306dfd98860950d58a403cfcbc9bd779a58227b3f7"
  else
    # renovate: datasource=custom.bento-darwin-amd64 depName=catatsuy/bento asset=bento-darwin-amd64.tar.gz
    url "https://github.com/catatsuy/bento/releases/download/v0.3.9/bento-darwin-amd64.tar.gz"
    sha256 "d4075746098930ef7852d6d715c814db549a18c47193700fb320a0d41d602fdc"
  end

  def install
    bin.install "bento"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bento -version 2>&1")
  end
end
