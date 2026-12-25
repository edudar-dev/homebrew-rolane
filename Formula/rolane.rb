class Rolane < Formula
  desc "Scoped SDLC role identities (GitHub Apps) for agents"
  homepage "https://rolane.edudar.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edudar-dev/rolane/releases/download/v0.2.0/rolane-0.2.0-macos-arm64.tar.gz"
      sha256 "83d3eae327f1d6aca1651ea05377d82aa45ba7c679c6678993f1123b5994bddc"
    end
    on_intel do
      url "https://github.com/edudar-dev/rolane/releases/download/v0.2.0/rolane-0.2.0-macos-x64.tar.gz"
      sha256 "862c0fbbbb8c6def47fd12eb00eaaa54e0053df0a062b4c8d59405428092bfb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edudar-dev/rolane/releases/download/v0.2.0/rolane-0.2.0-linux-arm64.tar.gz"
      sha256 "7c317478007913fed39bca97b398bf6cf534d0db83ead8ec152aeefab01c8d0c"
    end
    on_intel do
      url "https://github.com/edudar-dev/rolane/releases/download/v0.2.0/rolane-0.2.0-linux-x64.tar.gz"
      sha256 "386c61ad7f7497caa73828ad54035f84240cc0c8920be8cbff4e549f887a5de4"
    end
  end

  def install
    bin.install "rolane"
  end

  test do
    assert_match "Usage: rolane", shell_output("#{bin}/rolane --help")
  end
end
