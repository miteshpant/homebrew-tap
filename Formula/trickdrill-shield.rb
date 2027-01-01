# Homebrew formula. scripts/release.sh fills in the version and checksums.
class TrickdrillShield < Formula
  desc "Holds an AI agent back: only its project, only addresses you allow"
  homepage "https://github.com/miteshpant/trickdrill/blob/main/docs/SHIELD.md"
  version "0.3.0"
  license "FSL-1.1-ALv2"
  base = "https://github.com/miteshpant/trickdrill/releases/download/v0.3.0/trickdrill-shield_0.3.0"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "9ab406ca63d3129473a5e0b554065b12c22fd3b1e8acd5ba4e919aa574839653"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "4b1884021aec6755716ab5f66997c522438d4d63e446022c2754d8ee30f3733d"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "b71ff1cffc5e59aaa1ddd6fcf12aa54685cab66b9aed859b0c223a1dceeea4fe"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "17483098b415e54d9a8f52bd60a7276e7be2a692b91fdb51a07ea84a615df9c0"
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
