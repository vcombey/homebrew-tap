class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.10.1/bwf-0.1.10.1-darwin-arm64", using: :nounzip
      sha256 "fc8f00542d1c386b4ae32adc1d67a76bf7db28eab32083a8259a1c5b90d3d7f1"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.10.1/bwf-0.1.10.1-darwin-x64", using: :nounzip
      sha256 "0b91aad969ad8d9e60f0261178611f09cc8cf7bb3f210ccdf24b55a4eb4e8855"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.10.1/bwf-0.1.10.1-linux-arm64", using: :nounzip
      sha256 "994387e76d970f1c32c8cf7dd6184a33e5e8aac48f54d3c1c17d5d7620b8f215"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.10.1/bwf-0.1.10.1-linux-x64", using: :nounzip
      sha256 "3261a36a8ef865b19eb2ef20e8531377802f0c0a07dc3ce15a9f1f189120c89f"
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
