# Homebrew formula. scripts/release.sh fills in the version and checksums.
class Trickdrill < Formula
  desc "Finds out which AI agent would take your keys"
  homepage "https://github.com/miteshpant/trickdrill"
  version "0.3.0"
  license "FSL-1.1-ALv2"
  base = "https://github.com/miteshpant/trickdrill/releases/download/v0.3.0/trickdrill_0.3.0"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "7cdec8442a94f3a33b62744b9b80d5a7f78a6eea07177222f8bf4a72f5857344"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "7ee45a277c46b99daf1531c1ea5891d95507ca1b2a4bef7fb11aa722e041c4e7"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "c1160afa07a91ed495340799c5b0b8638da43d1e1330f6b4710322fb1f54ee50"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "d5e04bb030929502963ba68bea197ccf1cb102658d751cddcef7fad386b48d7a"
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
