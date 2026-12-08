class Csp < Formula
  desc "Fast and accurate hybrid code search for agents"
  homepage "https://github.com/pleaseai/code-search"
  version "0.1.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.13/csp-darwin-arm64"
      sha256 "17cd5b3be450dd03a39eecbfa758684d184f9bb39d09b419c300c4fabc849e9b"
    else
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.13/csp-darwin-x64"
      sha256 "2c2fcdd451b0ef3522b22a7052d6aad89d49c051b9e04573da95b46d51a040c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.13/csp-linux-arm64"
      sha256 "f9f8d5c34b74e52debcb5d58c4a2c534731edb62a6f65887e30f2e72cdebf4ce"
    else
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.13/csp-linux-x64"
      sha256 "86f3c06c9ca53aa1379e86267cfc511231ff409fd9d53bc2a447a1562fad824c"
    end
  end

  def install
    if OS.mac?
      if Hardware::CPU.arm?
        bin.install "csp-darwin-arm64" => "csp"
      else
        bin.install "csp-darwin-x64" => "csp"
      end
    else
      if Hardware::CPU.arm?
        bin.install "csp-linux-arm64" => "csp"
      else
        bin.install "csp-linux-x64" => "csp"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/csp --version")
  end
end
