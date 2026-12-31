# Homebrew formula. scripts/release.sh fills in the version and checksums.
class Trickdrill < Formula
  desc "Finds out which AI agent would take your keys"
  homepage "https://github.com/miteshpant/trickdrill"
  version "0.2.0"
  license "FSL-1.1-ALv2"
  base = "https://github.com/miteshpant/trickdrill/releases/download/v0.2.0/trickdrill_0.2.0"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "4dace27ca7078f0e6d3e04f831a77378b2618d2763e7f9fcb709d073d508397b"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "d5d3440cf13a2bc5d4b6b93e2471f71a08d8ef71c817cfee61f8fa18c9a7822b"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "cb34630a38c78ff3e3c2e47f167d333876061c89134b77089aae7bb4341a4d36"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "5bf40a13f274382913ef6c9da7838627082d0fa6ea603470fdbe54c1f5f02b13"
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
