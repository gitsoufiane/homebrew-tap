class Diablo < Formula
  desc "Minimal, ultra-fast, KV-cache-first YOLO AI agent harness in Rust"
  homepage "https://github.com/gitsoufiane/diablo"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.7.0/diablo-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "38e17e9e928ebd1ae18a3268f1b6c350785a3c83e7f5628dc9262311cd53f0d1"
    end
    on_intel do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.7.0/diablo-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "4d5a6a6b9606a5b40bdce81d93743d6f9e80a4b7d8c2aa509510fe3878a0a3eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.7.0/diablo-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fecb4f79ba653eddc7136c8c208b7959a7dbefd283d4d3ad304b355c3170160e"
    end
    on_intel do
      url "https://github.com/gitsoufiane/diablo/releases/download/v0.7.0/diablo-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be0a1946bf0407f4a611273c0460c713fc798314e9879ac31e2633740caf72f5"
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
