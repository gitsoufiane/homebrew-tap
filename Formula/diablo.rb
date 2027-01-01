class Diablo < Formula
  desc "Minimal, ultra-fast, KV-cache-first YOLO AI agent harness in Rust"
  homepage "https://github.com/gitsoufiane/diablo"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.3/diablo-v0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "71a080f1c7057aeb9119688ba63fdd685367d9d4b0ed03b253f3cef818f971ee"
    end
    on_intel do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.3/diablo-v0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "219bb38c53ba6d5a0945d9e4229b5fe220dc0a23f8322d2484a963afec580b7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.3/diablo-v0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "837d9f709c361598abc86ddb3c5d804314a8c2465971d0ae8080eb47d902e902"
    end
    on_intel do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.3/diablo-v0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9175979caf19e51006e1cd98e067e0d56f9903e09d71a5fe7ef1b7724ec17480"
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
