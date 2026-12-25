class Wt < Formula
  desc "Git worktrees in one command"
  homepage "https://github.com/gitsoufiane/wt-rust"
  url "https://github.com/gitsoufiane/wt-rust/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "65eeebb15516a16aa18d9dcd7f1ff06d70c593f74b07eb96cb021e4503466c29"
  license "MIT"
  head "https://github.com/gitsoufiane/wt-rust.git", branch: "main"

  depends_on "rust" => :build
  depends_on "fzf"

  conflicts_with "worktrunk", because: "both install a `wt` command"

  def install
    system "cargo", "install", *std_cargo_args
    generate_completions_from_executable(bin/"wt", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wt --version")
  end
end
