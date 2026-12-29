class Axs < Formula
  desc "Remote shell for people and agents that survives a lost connection"
  homepage "https://github.com/Lab86-io/axs"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Lab86-io/axs/releases/download/v0.4.0/axs-darwin-arm64"
      sha256 "79cbbbc87a624bbe36f3538c973592d4e3a18036659de7e1e394c329cfb30191"
    end
    on_intel do
      url "https://github.com/Lab86-io/axs/releases/download/v0.4.0/axs-darwin-amd64"
      sha256 "7028712487a625129a9f55ac3809a63b18cbaf5597fad3982fc632d6aef94ed2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Lab86-io/axs/releases/download/v0.4.0/axs-linux-arm64"
      sha256 "b2006fb366976a294a735cd4468ccd419d31f26109fa443cc7ec17189804b17a"
    end
    on_intel do
      url "https://github.com/Lab86-io/axs/releases/download/v0.4.0/axs-linux-amd64"
      sha256 "66db4fdeec21268fcf635b1637809b68ba2f6dfd27018e534ec0d8eb18385d40"
    end
  end

  def install
    bin.install Dir["axs-*"].first => "axs"
    chmod 0755, bin/"axs"
    generate_completions_from_executable(bin/"axs", "completion", shells: [:bash, :zsh, :fish])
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
