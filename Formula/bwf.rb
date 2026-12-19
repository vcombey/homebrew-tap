class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.11.0/bwf-0.1.11.0-darwin-arm64", using: :nounzip
      sha256 "c96a467087c06fc2047fdb1d8c1c0f6a2163f72e9f1b064099c3af76f6460d99"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.11.0/bwf-0.1.11.0-darwin-x64", using: :nounzip
      sha256 "3789b2a1abe44281a16634fba9f514fa1f4aa11bb81d7536d03bc3f2d9648630"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.11.0/bwf-0.1.11.0-linux-arm64", using: :nounzip
      sha256 "019b44d6f08455237e440897b1ba7f29b0bb55cdd422e7fbdcc61875ca5462cd"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.11.0/bwf-0.1.11.0-linux-x64", using: :nounzip
      sha256 "2fd69888de2e4c38596920e266e08f015fde5504b6d9faed1e30665512a59407"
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
