class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.6.0/bwf-0.1.6.0-darwin-arm64", using: :nounzip
      sha256 "1351dd5a82223166a81250c1a46caf8a234e4e8c3bf3eca2779e88c6470be0b6"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.6.0/bwf-0.1.6.0-darwin-x64", using: :nounzip
      sha256 "cf403a8a35eb512a82c7cdeb0d26c8b360de013130f86fc2e161eb6d6ce8b37d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.6.0/bwf-0.1.6.0-linux-arm64", using: :nounzip
      sha256 "0be2bfe1c4e038f87abe085ff0f169b98205a78a479e14d85469a27eb230e333"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.6.0/bwf-0.1.6.0-linux-x64", using: :nounzip
      sha256 "8a3b18517b314d70e7cf6633eb2d8fadd5610eddf8a5f58bc33aaf887acb3928"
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
