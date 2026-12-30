# Homebrew formula. scripts/release.sh fills in the version and checksums.
class Trickdrill < Formula
  desc "Finds out which AI agent would take your keys"
  homepage "https://github.com/miteshpant/trickdrill"
  version "0.1.1"
  license "FSL-1.1-ALv2"
  base = "https://github.com/miteshpant/trickdrill/releases/download/v0.1.1/trickdrill_0.1.1"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "0c33980c74c4946534c315687681f4ecd5c974147488d9e41f895c41a5777d33"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "a0d29ba91d58eea1e84f7276468c7b0893cfdb968373f00bbc7484d59e370bfb"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "a9ad0da288196bc387c9ba2a692662f234098df47fc6cdb852d2c8829c557107"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "54557b399db31727c36a437b5af40ed88aadc75fadca36813d40e84605aa8cd6"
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
