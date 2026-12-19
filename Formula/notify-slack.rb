class NotifySlack < Formula
  desc "Post messages and snippets to Slack from the command line"
  homepage "https://github.com/catatsuy/notify_slack"
  version "0.5.18"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.arm?
    # renovate: datasource=custom.notify-slack-darwin-arm64 depName=catatsuy/notify_slack asset=notify_slack-darwin-arm64.tar.gz
    url "https://github.com/catatsuy/notify_slack/releases/download/v0.5.18/notify_slack-darwin-arm64.tar.gz"
    sha256 "c71f378e70badcd1a757f1fa0b451cc66f475a1723b97a956d1464bdf4a653a4"
  else
    # renovate: datasource=custom.notify-slack-darwin-amd64 depName=catatsuy/notify_slack asset=notify_slack-darwin-amd64.tar.gz
    url "https://github.com/catatsuy/notify_slack/releases/download/v0.5.18/notify_slack-darwin-amd64.tar.gz"
    sha256 "4853e0fe6576c7086adb199a312cbcc77bcb56d9d108062255cdae8c641acb94"
  end

  def install
    bin.install "notify_slack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/notify_slack -version 2>&1")
  end
end
