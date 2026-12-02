class GettokenExchanger < Formula
  desc "Token broker for AI agents - gettoken-exchanger"
  homepage "https://github.com/thruput-io/gettoken"
  url "https://github.com/thruput-io/tool-credential-broker/releases/download/v0.1.278/gettoken-0.1.278.tar.gz"
  sha256 "10fed2f361489eb4f996e886ea01cec4a98fb22fef5e47cf5ad3be61e0625935"
  license "Apache-2.0"

  depends_on "thruput-io/tap/gettoken-contract-exchange-request"
  depends_on "thruput-io/tap/gettoken-contract-secret-get-request"
  depends_on "thruput-io/tap/gettoken-contract-secret-get-response"
  depends_on "thruput-io/tap/gettoken-contract-token-response"
  depends_on "thruput-io/tap/gettoken-format"
  depends_on "thruput-io/tap/gettoken-parse"
  depends_on "thruput-io/tap/gettoken-secret-manager"

  def install
    system "make", "configured", "prefix=#{HOMEBREW_PREFIX}"
    (lib/"gettoken").install "components/exchanger/exchanger"
  end

  test do
    assert_predicate lib/"gettoken/exchanger", :exist?
  end
end
