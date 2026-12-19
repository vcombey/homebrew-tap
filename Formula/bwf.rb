class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.13.0/bwf-0.1.13.0-darwin-arm64", using: :nounzip
      sha256 "7fe4ea9ac7802987064a563bcee92302260547e1f311f11bdcc1e3191548acee"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.13.0/bwf-0.1.13.0-darwin-x64", using: :nounzip
      sha256 "35f858841727bc3674f209eafc9af0343c2cb20c7b26d7e058bbb8c0e797513f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.13.0/bwf-0.1.13.0-linux-arm64", using: :nounzip
      sha256 "9ae575d2de8930fd1c181b32e2d0d662a7a25501cf83403d5fcc17f8e20f1398"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.13.0/bwf-0.1.13.0-linux-x64", using: :nounzip
      sha256 "de4936c8c2e5fcdc907afe019e6a122c06591b63805c96d87a1417bf523f10e6"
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
