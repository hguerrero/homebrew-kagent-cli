class KagentCli < Formula
  desc "CLI for kagent, the Kubernetes native framework for building AI agents"
  homepage "https://kagent.dev"
  # Default (macOS Apple silicon) source; the blocks below override it per platform.
  url "https://github.com/kagent-dev/kagent/releases/download/v1.1.1/kagent-darwin-arm64"
  sha256 "0d487a4598e01d04792ad71308fe526d4365eb94ad677679e3df9ead4f50a6a7"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_intel do
      url "https://github.com/kagent-dev/kagent/releases/download/v1.1.1/kagent-darwin-amd64"
      sha256 "402b5a7d86d4b32f53c889948fa89249dbd24d366430f0d25ea0e2be592cc4be"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kagent-dev/kagent/releases/download/v1.1.1/kagent-linux-amd64"
      sha256 "62390a7f92d5bcb7ac4f803dfe2fa71753a27879702845c1b37b09757d7e5829"
    end
    on_arm do
      url "https://github.com/kagent-dev/kagent/releases/download/v1.1.1/kagent-linux-arm64"
      sha256 "b79e22070963a4d802422e72c3cac191682e389ab446a5582d3906e626cb7415"
    end
  end

  # Installs the same `kagent` binary as the homebrew/core formula (built from source).
  conflicts_with "kagent", because: "both install a `kagent` binary"

  def install
    # The release asset is a bare, prebuilt binary named kagent-<os>-<arch>.
    binary = Dir["kagent-*"].first
    chmod 0755, binary
    bin.install binary => "kagent"

    generate_completions_from_executable(bin/"kagent", shell_parameter_format: :cobra)
  end

  def caveats
    <<~EOS
      The kagent CLI should match the kagent version deployed in your cluster.
      Installing kagent into a cluster also requires `kubectl` and `helm` (v3).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kagent version")
  end
end
