class Axs < Formula
  desc "Remote shell for people and agents that survives a lost connection"
  homepage "https://github.com/Lab86-io/axs"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Lab86-io/axs/releases/download/v0.5.1/axs-darwin-arm64"
      sha256 "e3a9b89fbdfe17bb41140d16d4a1513db9408f4d2b534456427eec0f00972055"
    end
    on_intel do
      url "https://github.com/Lab86-io/axs/releases/download/v0.5.1/axs-darwin-amd64"
      sha256 "e8b5074fca41bcf4a1f90e9ab6840a6a9d22d6b30b566cb636388b5e97d8c579"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Lab86-io/axs/releases/download/v0.5.1/axs-linux-arm64"
      sha256 "a0838595847e21bd2f537c5f982f2ae93421ddde6b7ada2961a6b54936e99ef1"
    end
    on_intel do
      url "https://github.com/Lab86-io/axs/releases/download/v0.5.1/axs-linux-amd64"
      sha256 "8245cd067a0b670372ab28dc757e53f75ce005c1e9a610cb5f4c11384a6ab890"
    end
  end

  def install
    bin.install Dir["axs-*"].first => "axs"
    chmod 0755, bin/"axs"
    generate_completions_from_executable(bin/"axs", "completion")
  end

  def caveats
    <<~EOS
      To let another machine connect to this one:
        axs pair
      After an upgrade, this restarts the server and ends its open terminals:
        axs service install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axs version")
  end
end
