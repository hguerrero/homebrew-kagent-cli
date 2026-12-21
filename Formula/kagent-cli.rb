class KagentCli < Formula
  desc "CLI for kagent, the Kubernetes native framework for building AI agents"
  homepage "https://kagent.dev"
  # Default (macOS Apple silicon) source; the blocks below override it per platform.
  url "https://github.com/kagent-dev/kagent/releases/download/v1.1.0/kagent-darwin-arm64"
  sha256 "9339f2aee352d68462b5dd8f249502281e01039ccdddf511472aade802d12314"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_intel do
      url "https://github.com/kagent-dev/kagent/releases/download/v1.1.0/kagent-darwin-amd64"
      sha256 "1dc755eaf99338bb4512708da2da273522b8de653a6573eaeeab0c16c92b52cb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kagent-dev/kagent/releases/download/v1.1.0/kagent-linux-amd64"
      sha256 "72f0a3554eab349298ea7214b6910767fcc9f94fcf9450168bd02697cf7ec036"
    end
    on_arm do
      url "https://github.com/kagent-dev/kagent/releases/download/v1.1.0/kagent-linux-arm64"
      sha256 "a509191fa43f3ddf7f3174829f4af7be2206685bb1594e20267e3b4f5f5dcec6"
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
