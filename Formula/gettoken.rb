class Gettoken < Formula
  desc "Token broker for AI agents - gettoken"
  homepage "https://github.com/thruput-io/gettoken"
  url "https://github.com/thruput-io/tool-credential-broker/releases/download/v0.1.282/gettoken-0.1.282.tar.gz"
  sha256 "0c26c8dcd5d2c7867a7750b652e2500c75472b48e28210889414e3d30c26e05f"
  license "Apache-2.0"

  depends_on "thruput-io/tap/gettoken-contract-agent-capability-request"
  depends_on "thruput-io/tap/gettoken-contract-agent-list-request"
  depends_on "thruput-io/tap/gettoken-format"

  def install
    system "make", "configured", "prefix=#{HOMEBREW_PREFIX}"
    bin.install "tools/gettoken/bin/gettoken"
  end

  test do
    assert_predicate bin/"gettoken", :exist?
  end
end
