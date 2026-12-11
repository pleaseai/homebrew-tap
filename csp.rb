class Csp < Formula
  desc "Fast and accurate hybrid code search for agents"
  homepage "https://github.com/pleaseai/code-search"
  version "0.1.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.16/csp-darwin-arm64"
      sha256 "4d2e93339f75a590a3b37c9179f3ff70351ba11ff7d82cf10089cfa19c731aca"
    else
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.16/csp-darwin-x64"
      sha256 "ef7523eb894bf8ed15478940f87e9644587935a85d1e5359674445fcb9aac968"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.16/csp-linux-arm64"
      sha256 "660347fe7381a5d78beb7545ecd76968cd48fd22dd6c35e848ceb1864139a1bc"
    else
      url "https://github.com/pleaseai/code-search/releases/download/v0.1.16/csp-linux-x64"
      sha256 "8878d7add92757f0ca925b1c91ea807ef3d937fca78dab9f4cf65b138aececa2"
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
