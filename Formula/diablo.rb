class Diablo < Formula
  desc "Minimal, ultra-fast, KV-cache-first YOLO AI agent harness in Rust"
  homepage "https://github.com/gitsoufiane/diablo"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.2/diablo-v0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "853f23d58438e7d59978da2b4386c783abca8160cd6acbc57bf44f08828f1681"
    end
    on_intel do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.2/diablo-v0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "da80f534fef5a022d4107193fb3eac894b5462c6aa98b1c72753c022843c4b4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.2/diablo-v0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "64f32c8172321b61c61c7e2ca6efa5a864f6156724a3bbd80d0b596c42f91e6f"
    end
    on_intel do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.2/diablo-v0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "062f7e9a9ecef3751fd45ee491f679dc6de7f8595cbd32b551d5532114a04924"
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
