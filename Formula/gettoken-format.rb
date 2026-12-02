class GettokenFormat < Formula
  desc "Token broker for AI agents - gettoken-format"
  homepage "https://github.com/thruput-io/gettoken"
  url "https://github.com/thruput-io/tool-credential-broker/releases/download/v0.1.278/gettoken-0.1.278.tar.gz"
  sha256 "10fed2f361489eb4f996e886ea01cec4a98fb22fef5e47cf5ad3be61e0625935"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    system "make", "contract", "prefix=#{HOMEBREW_PREFIX}"
    (lib/"gettoken").install "build/bin/format"
  end

  test do
    assert_predicate lib/"gettoken/format", :exist?
  end
end
