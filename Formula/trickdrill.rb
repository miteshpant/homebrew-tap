# Homebrew formula. scripts/release.sh fills in the version and checksums.
class Trickdrill < Formula
  desc "Finds out which AI agent would take your keys"
  homepage "https://github.com/miteshpant/trickdrill"
  version "0.2.1"
  license "FSL-1.1-ALv2"
  base = "https://github.com/miteshpant/trickdrill/releases/download/v0.2.1/trickdrill_0.2.1"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "50c30151ef0e99a6e20b8e535b7fae9159d36e7eb285ecc18b21c40fc03656e3"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "46d1fc3d501b23a71792ef020e1f9bd50b768997635e82f956401f4fbc9a69d8"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "edf09a84e6e99b7e75114169a040e3b74916349d7a0580891f1c0195e6d2efea"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "e4e35a32e00baa0fd4ed0b7ab6d70df2bc88d9ed26138834f61e3060309e418a"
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
