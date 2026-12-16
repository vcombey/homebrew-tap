class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.3.0/bwf-0.1.3.0-darwin-arm64", using: :nounzip
      sha256 "1d9e494e17c0369d0aef4391f94ede4f5eddaa368dc3783d53436b763e468fa8"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.3.0/bwf-0.1.3.0-darwin-x64", using: :nounzip
      sha256 "9c042f9cc2cb2a53af2d1e63e44e282c47bbfe2d196521e0762bcbe942553769"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.3.0/bwf-0.1.3.0-linux-arm64", using: :nounzip
      sha256 "63ed70b269a0d368b5654ec06084bcb8dbb4a3155df936e9a76b0034b671f990"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.3.0/bwf-0.1.3.0-linux-x64", using: :nounzip
      sha256 "fb63c0b71939ee8edf0785cae5b9784ea66b960037adc346bd37d48b5cce4fc1"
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
