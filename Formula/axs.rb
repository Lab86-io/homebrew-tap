class Axs < Formula
  desc "Remote shell for people and agents that survives a lost connection"
  homepage "https://github.com/Lab86-io/axs"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Lab86-io/axs/releases/download/v0.5.0/axs-darwin-arm64"
      sha256 "1506e55e978cc49ffb1d28b0b274fa3ea0d7456e9ea4284a1419fd5a9b75e133"
    end
    on_intel do
      url "https://github.com/Lab86-io/axs/releases/download/v0.5.0/axs-darwin-amd64"
      sha256 "f1d390bec1d89f69d7ddbf3e9e9712e1fa85067e8d6e9cec8086306e34aa2512"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Lab86-io/axs/releases/download/v0.5.0/axs-linux-arm64"
      sha256 "89a8e523af332b71acd54460a444a9423d72c3fed49a53903b04e72329029e91"
    end
    on_intel do
      url "https://github.com/Lab86-io/axs/releases/download/v0.5.0/axs-linux-amd64"
      sha256 "4022029e298021f0080a46374438da54d31f7991aba702260a6a37d3eca3f9be"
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
