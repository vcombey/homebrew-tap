class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.2.0/bwf-0.1.2.0-darwin-arm64", using: :nounzip
      sha256 "edf1b7cbb68192b48dd7425b87fd667bc39602052bd19fbb76382d6248f3e4d0"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.2.0/bwf-0.1.2.0-darwin-x64", using: :nounzip
      sha256 "4bda786e9b4d720b29d28588799aa7a3f773472da1658b5bddd0c78a25911a32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.2.0/bwf-0.1.2.0-linux-arm64", using: :nounzip
      sha256 "fbaa2d41ab5cd2aab2d5711397733bb129a61a6c52cb61c190e4a5b4cf8a848d"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.2.0/bwf-0.1.2.0-linux-x64", using: :nounzip
      sha256 "415d8657911876418e49f23ee37a46d123140b6dcd7a6f3ebdb0a19219e6a3ee"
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
