class GettokenContractSecretGetRequestVersion < Formula
  desc "Token broker for AI agents - gettoken-contract-secret-get-request-version"
  homepage "https://github.com/thruput-io/gettoken"
  url "https://github.com/thruput-io/tool-credential-broker/releases/download/v0.1.278/gettoken-0.1.278.tar.gz"
  sha256 "10fed2f361489eb4f996e886ea01cec4a98fb22fef5e47cf5ad3be61e0625935"
  license "Apache-2.0"

  depends_on "thruput-io/tap/gettoken-contract-defs"

  def install
    (share/"gettoken/contracts").install "contracts/secret-get-request-version.schema.json"
  end

  test do
    assert_predicate share/"gettoken/contracts/secret-get-request-version.schema.json", :exist?
  end
end
