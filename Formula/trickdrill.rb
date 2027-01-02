# Homebrew formula. scripts/release.sh fills in the version and checksums.
class Trickdrill < Formula
  desc "Finds out which AI agent would take your keys"
  homepage "https://github.com/miteshpant/trickdrill"
  version "0.4.0"
  license "FSL-1.1-ALv2"
  base = "https://github.com/miteshpant/trickdrill/releases/download/v0.4.0/trickdrill_0.4.0"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "de8b7ce47953c74bf34c18baf6de0ae8424705a08fa04fd355c34fc52c1a2f92"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "ff64c9b4c8cd99387a0d3d22e873a6b9ca73dfb278e59f515611a45c455b3bac"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "1b00ca03f7a55305aa71934bf8f14688cbc8515fec12c200b5838a87fb288938"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "ba42a8999aafb30b43798cd382c50cb9586190775780c5cb6dcab07a5bd92872"
    end
  end

  def install
    bin.install "trickdrill", "trickdrill-server"
  end

  def caveats
    <<~EOS
      Start it, and open your page:
        trickdrill up
      Before you remove it:
        trickdrill uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trickdrill version")
  end
end
