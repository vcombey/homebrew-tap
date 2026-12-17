class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.5.0/bwf-0.1.5.0-darwin-arm64", using: :nounzip
      sha256 "c8a4e1f4167f00247a9133c7670efed37fc28dec6621a5acb7dd55e969ee78e1"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.5.0/bwf-0.1.5.0-darwin-x64", using: :nounzip
      sha256 "d50c889d446c5e0bb839bd2106a78edebd2983e66e4998f391fe0e84d1dc423d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.5.0/bwf-0.1.5.0-linux-arm64", using: :nounzip
      sha256 "7a2928d3b8b836e2ced249943737ff7253576e5a9fcbbd7247fbec512f3e5d5d"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.5.0/bwf-0.1.5.0-linux-x64", using: :nounzip
      sha256 "8ee8e30a4ccdd20ca0df5c2b72f567c0d09180fa1c1aef3822bc0ea0fa56b872"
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
