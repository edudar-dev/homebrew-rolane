class Rolane < Formula
  desc "Scoped SDLC role identities (GitHub Apps) for agents"
  homepage "https://rolane.edudar.dev"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/edudar-dev/rolane/releases/download/v0.3.0/rolane-0.3.0-macos-arm64.tar.gz"
      sha256 "33c2b716733a4f5a3c52b8068e5ce82cbf69d97c7bd0f47e668d2fe691b4435a"
    end
    on_intel do
      url "https://github.com/edudar-dev/rolane/releases/download/v0.3.0/rolane-0.3.0-macos-x64.tar.gz"
      sha256 "8c9d5f3acc736a4e471b5ea09a948c4b2bafa786523a0483bda0cbfb454f74d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edudar-dev/rolane/releases/download/v0.3.0/rolane-0.3.0-linux-arm64.tar.gz"
      sha256 "cd64a563695a2081d59be0d8b1491ee516939ce89b44035ad0c92a3900c3dff7"
    end
    on_intel do
      url "https://github.com/edudar-dev/rolane/releases/download/v0.3.0/rolane-0.3.0-linux-x64.tar.gz"
      sha256 "9cddc811af7b8a1c8ec26d1d27ee90733fdefbda51a58c6a01ff639731c8c68a"
    end
  end

  def install
    bin.install "rolane"
  end

  test do
    assert_match "Usage: rolane", shell_output("#{bin}/rolane --help")
  end
end
