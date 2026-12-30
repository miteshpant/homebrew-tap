# Homebrew formula. scripts/release.sh fills in the version and checksums.
class TrickdrillShield < Formula
  desc "Holds an AI agent back: only its project, only addresses you allow"
  homepage "https://github.com/miteshpant/trickdrill/blob/main/docs/SHIELD.md"
  version "0.1.1"
  license "FSL-1.1-ALv2"
  base = "https://github.com/miteshpant/trickdrill/releases/download/v0.1.1/trickdrill-shield_0.1.1"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "8b469d965e0e9db6c58b990a1574893965a4a480bc02d1fc0a769142d5d9fc50"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "3670453cabc0e316d6f10de00cd92fb2f54f6a2b5b0c298c602c9967289280a8"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "da150b27543c03648edf73a84c5142ee5447619318fb74ab458a2211282cf176"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "5d4aef1631de0e86885522a5f1a8e8132e26f376e2000d0cad94c88af1ac4dda"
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
