# Homebrew formula. scripts/release.sh fills in the version and checksums.
class TrickdrillShield < Formula
  desc "Holds an AI agent back: only its project, only addresses you allow"
  homepage "https://github.com/miteshpant/trickdrill/blob/main/docs/SHIELD.md"
  version "0.1.0"
  license "FSL-1.1-ALv2"
  base = "https://github.com/miteshpant/trickdrill/releases/download/v0.1.0/trickdrill-shield_0.1.0"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "2aa3088d0ea42176bd8bb1172af8b1caff04a9bef1efd4e079d1f09b26d15302"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "9c003da94ccda90f7c33bed8964e777568ca79d13ed76e64344fd655d3b7cda9"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "c358266136fc39295203841a11f870da23465f9d94a7252fb44508f57bb7724b"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "327ffa532eaf3c0c06084e8ca6726665324daeaaf8f2c4ee3ac61b10237f410d"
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
