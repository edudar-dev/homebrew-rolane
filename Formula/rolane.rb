class Rolane < Formula
  desc "Scoped SDLC role identities (GitHub Apps) for agents"
  homepage "https://rolane.edudar.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edudar-dev/rolane/releases/download/v0.1.0/rolane-0.1.0-macos-arm64.tar.gz"
      sha256 "00a678f2af5f2427c30aa68bfdfcc2344a3a71a0a8cfa5a09861b6bc89d303f2"
    end
    on_intel do
      url "https://github.com/edudar-dev/rolane/releases/download/v0.1.0/rolane-0.1.0-macos-x64.tar.gz"
      sha256 "3b184fb1bce491928dd03ff9786059bace12d0e4015e9e96380bedd1861fe281"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edudar-dev/rolane/releases/download/v0.1.0/rolane-0.1.0-linux-arm64.tar.gz"
      sha256 "51b2137cfa19dbaa0b195e6e865b7982fd8e261516ad5fa6d469a89bf1b14a38"
    end
    on_intel do
      url "https://github.com/edudar-dev/rolane/releases/download/v0.1.0/rolane-0.1.0-linux-x64.tar.gz"
      sha256 "9890c809bf6865f3d7c7d97620c74a4f4bccc565ffdc8fba27d168b2c881e390"
    end
  end

  def install
    bin.install "rolane"
  end

  test do
    assert_match "Usage: rolane", shell_output("#{bin}/rolane --help")
  end
end
