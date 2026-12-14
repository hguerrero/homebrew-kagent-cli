class KagentCli < Formula
  desc "CLI for kagent, the Kubernetes native framework for building AI agents"
  homepage "https://kagent.dev"
  # Default (macOS Apple silicon) source; the blocks below override it per platform.
  url "https://github.com/kagent-dev/kagent/releases/download/v1.0.2/kagent-darwin-arm64"
  sha256 "01fdea62bde489cd36a8d2b100a8ec7361958718be43f9e2773cf6a818fe47d9"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_intel do
      url "https://github.com/kagent-dev/kagent/releases/download/v1.0.2/kagent-darwin-amd64"
      sha256 "5817df641eec5bd4c8792b82fc43bbd30c97c0616e22e1fd793d27cfdefa142a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kagent-dev/kagent/releases/download/v1.0.2/kagent-linux-amd64"
      sha256 "48f647fbb50fe478a8eebf8ad3fb8d16af3f432480e08906144e013c24ae8c2b"
    end
    on_arm do
      url "https://github.com/kagent-dev/kagent/releases/download/v1.0.2/kagent-linux-arm64"
      sha256 "22c85a900d37a4bfb9657ac6517a81d8dd157bb4ce5457ce00cf84b605161af4"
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
