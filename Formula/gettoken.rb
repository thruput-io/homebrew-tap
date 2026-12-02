class Gettoken < Formula
  desc "Token broker for AI agents - gettoken"
  homepage "https://github.com/thruput-io/gettoken"
  url "https://github.com/thruput-io/tool-credential-broker/releases/download/v0.1.278/gettoken-0.1.278.tar.gz"
  sha256 "10fed2f361489eb4f996e886ea01cec4a98fb22fef5e47cf5ad3be61e0625935"
  license "Apache-2.0"

  depends_on "thruput-io/tap/gettoken-contract-agent-capability-request"
  depends_on "thruput-io/tap/gettoken-contract-agent-list-request"
  depends_on "thruput-io/tap/gettoken-format"
  depends_on "thruput-io/tap/gettoken-token-requester"

  def install
    system "make", "configured", "prefix=#{HOMEBREW_PREFIX}"
    bin.install "tools/gettoken/bin/gettoken"
  end

  test do
    assert_predicate bin/"gettoken", :exist?
  end
end
