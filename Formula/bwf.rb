class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.8.0/bwf-0.1.8.0-darwin-arm64", using: :nounzip
      sha256 "1d135f4af280a470169873b5e4a7daa3edc93d3911b89d417962fc6706641326"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.8.0/bwf-0.1.8.0-darwin-x64", using: :nounzip
      sha256 "26ff245d586d2167f1c146697de15ea174f742c61570561669f1616fca052995"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.8.0/bwf-0.1.8.0-linux-arm64", using: :nounzip
      sha256 "1f112da7e612ea860215eb7d1c70adca6ac554f8723c546fc0c26d1eb9adbd97"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.8.0/bwf-0.1.8.0-linux-x64", using: :nounzip
      sha256 "f9818d8da8b3e137ce3e954dc9bb376ce01be28bd3c4495f0ae9a51de3ea90c9"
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
