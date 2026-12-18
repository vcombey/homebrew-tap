class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.9.0/bwf-0.1.9.0-darwin-arm64", using: :nounzip
      sha256 "60efe3f57df038dc6952e01cda704f580f975d2cc3ab4bc5dd4ece2cc373b398"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.9.0/bwf-0.1.9.0-darwin-x64", using: :nounzip
      sha256 "341617322b2e9b29500861ab612e857c89da64d34460327cd4f630762c8d638c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.9.0/bwf-0.1.9.0-linux-arm64", using: :nounzip
      sha256 "ac86e14ca9bd38e46608b6b94fc226940fed28521ee7e4579df8536958ce2461"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.9.0/bwf-0.1.9.0-linux-x64", using: :nounzip
      sha256 "e788d1d1877a0eec4af43f668fa72a2c2b2cc8661f5475cc8210827b375ab1ea"
    end
  end

  def install
    bin.install Dir["bwf-*"].first => "bwf"
    chmod 0755, bin/"bwf"
  end

  test do
    assert_predicate bin/"bwf", :executable?
  end
end
