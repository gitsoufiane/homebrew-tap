class Diablo < Formula
  desc "Minimal, ultra-fast, KV-cache-first YOLO AI agent harness in Rust"
  homepage "https://github.com/gitsoufiane/diablo"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.1/diablo-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "7d33fb3b76d70b2e954da15929bda757eac393af4170f1c5fd9de0ddca429410"
    end
    on_intel do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.1/diablo-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "acadf00c5d477bda9b483309651a0aa2de0d53b1dba1e503ddc650768c9a88a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.1/diablo-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c8e47ed4e8b72e8f2055c9d54c57917e926815551b6606aba1bc9dbbbb77b89"
    end
    on_intel do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.1/diablo-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1cb6672431d9aed9132733afddb57c4626511be53e6c66e9cf69f1eefddf1079"
    end
  end

  head do
    url "https://github.com/gitsoufiane/diablo.git", branch: "main"
    depends_on "rust" => :build
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "."), "--bin", "diablo"
    else
      bin.install "diablo"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diablo --version")
  end
end
