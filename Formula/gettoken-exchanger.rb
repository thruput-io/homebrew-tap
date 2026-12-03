class GettokenExchanger < Formula
  desc "Token broker for AI agents - gettoken-exchanger"
  homepage "https://github.com/thruput-io/gettoken"
  url "https://github.com/thruput-io/tool-credential-broker/releases/download/v0.1.282/gettoken-0.1.282.tar.gz"
  sha256 "0c26c8dcd5d2c7867a7750b652e2500c75472b48e28210889414e3d30c26e05f"
  license "Apache-2.0"

  depends_on "thruput-io/tap/gettoken-contract-downgrade-request"
  depends_on "thruput-io/tap/gettoken-contract-downgrade-response"
  depends_on "thruput-io/tap/gettoken-contract-secret-get-request"
  depends_on "thruput-io/tap/gettoken-contract-secret-get-response"
  depends_on "thruput-io/tap/gettoken-contract-token-response"
  depends_on "thruput-io/tap/gettoken-format"
  depends_on "thruput-io/tap/gettoken-parse"

  def install
    system "make", "configured", "prefix=#{HOMEBREW_PREFIX}"
    (lib/"gettoken").install "components/exchanger/exchanger"
  end

  test do
    assert_predicate lib/"gettoken/exchanger", :exist?
  end
end
