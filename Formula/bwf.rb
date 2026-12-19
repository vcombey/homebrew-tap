class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.12.0/bwf-0.1.12.0-darwin-arm64", using: :nounzip
      sha256 "4acf2db9904a63007cd56498304d31e7729cd69e1936ba142d7f02b0e85f5ab0"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.12.0/bwf-0.1.12.0-darwin-x64", using: :nounzip
      sha256 "d3ffe12b42f7916b398a07a3e58fa56fae6d6d28834fae188c2bc7101892832e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.12.0/bwf-0.1.12.0-linux-arm64", using: :nounzip
      sha256 "be8c25577949ef02cf9dd044c43faff1a2084130766db0b84649fb7262820d37"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.12.0/bwf-0.1.12.0-linux-x64", using: :nounzip
      sha256 "2363b9503b9be86e1cf4ae8c65a46859e0a2df25635a9d86dc7ee85c324f1e10"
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
