class Csp < Formula
  desc "Fast and accurate hybrid code search for agents"
  homepage "https://github.com/pleaseai/code-search"
  version "0.1.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.15/csp-darwin-arm64"
      sha256 "caa351fb964a737e987aa0db40ab81889eabf7e5d6399b5131a8a3ef6c6a951c"
    else
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.15/csp-darwin-x64"
      sha256 "e0d7be186cbd37ce73a4e716b8adb0c828c01d8c0834deb26e68a15115de7b4a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.15/csp-linux-arm64"
      sha256 "dfe32fd804df4d64431753913a293c00da43c84a67046edd76066b01f44b20ca"
    else
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.15/csp-linux-x64"
      sha256 "dd57f80852bbe130de2cc60401c072bf3d5f4e380bd3faf8c8574bea54fc3d86"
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
