# Homebrew formula. scripts/release.sh fills in the version and checksums.
class TrickdrillShield < Formula
  desc "Holds an AI agent back: only its project, only addresses you allow"
  homepage "https://github.com/miteshpant/trickdrill/blob/main/docs/SHIELD.md"
  version "0.4.0"
  license "FSL-1.1-ALv2"
  base = "https://github.com/miteshpant/trickdrill/releases/download/v0.4.0/trickdrill-shield_0.4.0"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "1c2afcd91e42991794e10c1a1fef41042e0c232d6ff3aa1d644019e46076ff17"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "1db9d9c779f27fc74ffacc3a6d5655d61dac2779bea052b03154c019e5e1b172"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "08b3f71ba627fa28233f53a214b50c974801bb1e6a3a680e7f8a6a03a3dedacf"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "a3d894d5cd997f48bd630af53d058332e5acf79ad8dcc8cc9c6a55b328f97200"
    end
  end

  def install
    bin.install "trickdrill-shield"
    pkgshare.install "apparmor-profile" if OS.linux?
  end

  def caveats
    s = <<~EOS
      In a project:
        trickdrill-shield check
        trickdrill-shield run -- claude
    EOS
    if OS.linux?
      s += <<~EOS
        If check says that Ubuntu forbids it, an administrator must allow it once. The
        system then trusts that one path, so use a copy that only root can change:
          sudo install #{opt_bin}/trickdrill-shield /usr/local/bin/
          sudo install -m 644 #{opt_pkgshare}/apparmor-profile /etc/apparmor.d/trickdrill-shield
          sudo apparmor_parser -r /etc/apparmor.d/trickdrill-shield
          /usr/local/bin/trickdrill-shield check
        After each upgrade, repeat the first line.
      EOS
    end
    s
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trickdrill-shield version")
  end
end
