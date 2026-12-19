class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.10.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.10.2/bwf-0.1.10.2-darwin-arm64", using: :nounzip
      sha256 "7993ac4efd7ba379f99846b41154450ad2dfbd0b23fd61da42cefe4da209d3a2"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.10.2/bwf-0.1.10.2-darwin-x64", using: :nounzip
      sha256 "cd50b9f9a7940a620368e4b922a8fb19686c84b13950b8431d7eff89acbb1f57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.10.2/bwf-0.1.10.2-linux-arm64", using: :nounzip
      sha256 "445b6aa2f36280f4d46709c707a727d8900b47166104e2c9396308014a49e16e"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.10.2/bwf-0.1.10.2-linux-x64", using: :nounzip
      sha256 "9f14ba930d249853bb1b505c8fbee55bc7f8889d711b458b08feade31dd9ab50"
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
