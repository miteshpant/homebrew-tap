# Homebrew formula. scripts/release.sh fills in the version and checksums.
class TrickdrillShield < Formula
  desc "Holds an AI agent back: only its project, only addresses you allow"
  homepage "https://github.com/miteshpant/trickdrill/blob/main/docs/SHIELD.md"
  version "0.2.0"
  license "FSL-1.1-ALv2"
  base = "https://github.com/miteshpant/trickdrill/releases/download/v0.2.0/trickdrill-shield_0.2.0"
  on_macos do
    on_arm do
      url "#{base}_darwin_arm64.tar.gz"
      sha256 "3655704a690d352c9ba13f7275193889b2439cec2137215cf15f822089b11bcb"
    end
    on_intel do
      url "#{base}_darwin_amd64.tar.gz"
      sha256 "78564e94848c7de23c1e068f5d94cd4642770caafaebfca52bb6668c8d251d2e"
    end
  end
  on_linux do
    on_arm do
      url "#{base}_linux_arm64.tar.gz"
      sha256 "9c00db5df79e8bb34e1cc1d79455030a1e8d41e6ad519a174e318a863e41ee6c"
    end
    on_intel do
      url "#{base}_linux_amd64.tar.gz"
      sha256 "2193989507253741966bd31f1990440a3d1f0de092c7ac96d339edf999d9955c"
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
