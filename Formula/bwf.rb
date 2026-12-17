class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.7.0/bwf-0.1.7.0-darwin-arm64", using: :nounzip
      sha256 "fa43d1507556241ccc5d40a64c338403e5bdead1b67d59a2925c771759cf6fe0"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.7.0/bwf-0.1.7.0-darwin-x64", using: :nounzip
      sha256 "69539fdca8f036f65ba0e427c77eb0960f1f18921c86b8a5618c3556f64026d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.7.0/bwf-0.1.7.0-linux-arm64", using: :nounzip
      sha256 "a3a1564499c3dba0e5134c79dcb2f76e43d87e67c7da2bab97156f45f4791ba0"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.7.0/bwf-0.1.7.0-linux-x64", using: :nounzip
      sha256 "650aa330a95b3cd805b9ff1f48fbf2663dc1489e8fe7d15dd31888606df94075"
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
