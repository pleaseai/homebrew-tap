class Csp < Formula
  desc "Fast and accurate hybrid code search for agents"
  homepage "https://github.com/pleaseai/code-search"
  version "0.1.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.14/csp-darwin-arm64"
      sha256 "196e01aecfb3df2cab9081d9833c29435ba878af9b5ea12553b747271ad9b796"
    else
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.14/csp-darwin-x64"
      sha256 "519cfee66535c9706235668bef7e3b7a35d7a237fae491b0981cfc6e9dc64939"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.14/csp-linux-arm64"
      sha256 "089c3b112ec692ef0d63a6a95f083e65e8aee5c31ef0585a1d56f3944186f1b6"
    else
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.14/csp-linux-x64"
      sha256 "494fd908b23fc9846a4903372027e18a51b2f28cecb7d5c33cd7269c16124e79"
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
