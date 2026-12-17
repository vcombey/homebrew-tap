class Bwf < Formula
  desc "Build and serve Bend web applications"
  homepage "https://github.com/vcombey/bwf"
  version "0.1.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.4.0/bwf-0.1.4.0-darwin-arm64", using: :nounzip
      sha256 "42577a68db9858fef5a85d43653738bc52d3654cb648b0b558060af83b34201f"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.4.0/bwf-0.1.4.0-darwin-x64", using: :nounzip
      sha256 "ac93e80b7ecfd947db4f941685dfaf8a79a2a6ce2fb467fab0d336f82dd7e42a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.4.0/bwf-0.1.4.0-linux-arm64", using: :nounzip
      sha256 "b307654d4674359b3f58fcb71613cefe43986c38a6b01ef9def8b62f506156a3"
    end
    on_intel do
      url "https://github.com/vcombey/bwf/releases/download/cli-v0.1.4.0/bwf-0.1.4.0-linux-x64", using: :nounzip
      sha256 "a4ac3b1e54455a829d89a8fdfe7063af787fa6e53d0fd64175f9f5b6aeb0b21f"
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
