class GettokenFormat < Formula
  desc "Token broker for AI agents - gettoken-format"
  homepage "https://github.com/thruput-io/gettoken"
  url "https://github.com/thruput-io/tool-credential-broker/releases/download/v0.1.282/gettoken-0.1.282.tar.gz"
  sha256 "0c26c8dcd5d2c7867a7750b652e2500c75472b48e28210889414e3d30c26e05f"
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
