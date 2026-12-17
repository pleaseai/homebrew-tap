class Csp < Formula
  desc "Fast and accurate hybrid code search for agents"
  homepage "https://github.com/pleaseai/code-search"
  version "0.1.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.17/csp-darwin-arm64"
      sha256 "df91f13c2289040124fdcf1b7b37ff34f301d182c77f1aa45c956bf3f5c02cf5"
    else
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.17/csp-darwin-x64"
      sha256 "fea8b2a3981f1c617200a703ce31219c05e5f405c66c3a0835921482781dbea3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.17/csp-linux-arm64"
      sha256 "0dda2997963a697ef0fa836f948fbb717f80d795f858c3a816f5b5200d96b816"
    else
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.17/csp-linux-x64"
      sha256 "475b97c1f9a6a9d492bf2798ea005847e7b73b217af1bb5073fcfce7acf88ffd"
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
