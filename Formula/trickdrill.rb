# Homebrew formula. scripts/release.sh fills in the version and checksums.
class Trickdrill < Formula
  desc "Finds out which AI agent would take your keys"
  homepage "https://github.com/miteshpant/trickdrill"
  version "0.1.0"
  license "FSL-1.1-ALv2"
  base = "https://github.com/miteshpant/trickdrill/releases/download/v0.1.0/trickdrill_0.1.0"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "dabc945ad963584cca4266841afae93456c323ea7ef3b6e3fb35e744eeb35dc3"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "6487b93b52b45f26922b85dd26952b1c5e9ef00215aba8f33a306f88d63c705f"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "d04aaef73d3dedd68c83909a42b33bc99ad1c9d12e7712d93cfa64fffcc05995"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "120cd0d1238377fdec287bc5d1284402581dad2cd9757ce24b5a67dd9a5bb394"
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
