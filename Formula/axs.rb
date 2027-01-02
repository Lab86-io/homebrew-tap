class Axs < Formula
  desc "Remote shell for people and agents that survives a lost connection"
  homepage "https://github.com/Lab86-io/axs"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Lab86-io/axs/releases/download/v0.5.2/axs-darwin-arm64"
      sha256 "558b558fb98a9396b69065d8cc4afe86e883448397201e51e80c3044bc2aad97"
    end
    on_intel do
      url "https://github.com/Lab86-io/axs/releases/download/v0.5.2/axs-darwin-amd64"
      sha256 "d154b47f97f5bdb6896d0e2c536898e53a99bcd5ced5d0e4e42c1e682058c9b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Lab86-io/axs/releases/download/v0.5.2/axs-linux-arm64"
      sha256 "303def0d84221988586f37ec93f44687c847a2aeaab5b7b18d197b1dcdd92816"
    end
    on_intel do
      url "https://github.com/Lab86-io/axs/releases/download/v0.5.2/axs-linux-amd64"
      sha256 "72335427953aefe23bbd274e9610621e3d4dc48f5856c74589e67d01b595b310"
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
