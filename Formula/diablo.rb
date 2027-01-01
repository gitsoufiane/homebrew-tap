class Diablo < Formula
  desc "Minimal, ultra-fast, KV-cache-first YOLO AI agent harness in Rust"
  homepage "https://github.com/gitsoufiane/diablo"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.0/diablo-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "ffaded357d2480df2a95a02960f5c14c9110511ff52f711d049d4f922007fb4a"
    end
    on_intel do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.0/diablo-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "721a16798e8c7a11848231f4ed6143552dd0c3cda64a7af07e319d9a8b5fcab5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.0/diablo-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "773ee37ba06eed4c105a442e879263cd05e94725920be7e0b80da24bfb05cde1"
    end
    on_intel do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.0/diablo-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "409a475d666a6e66932d1a791c3583f68ad5597821922b04ab46388cb209f778"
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
