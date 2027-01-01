class Diablo < Formula
  desc "Minimal, ultra-fast, KV-cache-first YOLO AI agent harness in Rust"
  homepage "https://github.com/gitsoufiane/diablo"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.4/diablo-v0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "157c76eaa4e6834ed242365b5cda5fb6225b633dd75cb3179476c18a82c1d0b5"
    end
    on_intel do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.4/diablo-v0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "c89fc4331a481b8ec46d60738249e296ea4457b8a7b09049ae013d5d975187ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.4/diablo-v0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5762e83a46024e7e27e8f35ead4bc9d74ad63ce60cf3b03caa7e458c903ae6c7"
    end
    on_intel do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.6.4/diablo-v0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "05c09ef589414c6aadb6d128d320f1e32da3d9791989335444f7d6148b2d1677"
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
