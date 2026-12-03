class GettokenContractEntitlementsRequest < Formula
  desc "Token broker for AI agents - gettoken-contract-entitlements-request"
  homepage "https://github.com/thruput-io/gettoken"
  url "https://github.com/thruput-io/tool-credential-broker/releases/download/v0.1.282/gettoken-0.1.282.tar.gz"
  sha256 "0c26c8dcd5d2c7867a7750b652e2500c75472b48e28210889414e3d30c26e05f"
  license "Apache-2.0"

  depends_on "thruput-io/tap/gettoken-contract-defs"
  depends_on "thruput-io/tap/gettoken-entitlements"

  def install
    (share/"gettoken/contracts").install "contracts/entitlements-request.schema.json"
  end

  test do
    assert_predicate share/"gettoken/contracts/entitlements-request.schema.json", :exist?
  end
end
