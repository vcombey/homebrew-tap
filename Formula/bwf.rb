class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.1.0/bwf-0.1.1.0-darwin-arm64", using: :nounzip
      sha256 "fb5f5a3638aa245ae2735aa14f574e109c7a3b69acd82d8b32367b860e5348d8"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.1.0/bwf-0.1.1.0-darwin-x64", using: :nounzip
      sha256 "08713d0527def3b177c6e39b6d098114f52e4ee48111611ed5fe09ab32fd0554"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.1.0/bwf-0.1.1.0-linux-arm64", using: :nounzip
      sha256 "af2358b3d6da07b9e38e9d28287dd2c8f3413d91001b259f7d98214d26c0ce48"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.1.0/bwf-0.1.1.0-linux-x64", using: :nounzip
      sha256 "b96ea2f80bab96059c774e74a265ef42f2bcf7376db5e88f091db44dc3a8fced"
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
