class Owlbar < Formula
  desc "Menu bar status owl for CPU, RAM, disk and GPU that keeps your Mac awake"
  homepage "https://github.com/gitsoufiane/owlbar"
  url "https://github.com/gitsoufiane/owlbar/archive/refs/tags/v1.5.0.tar.gz"
  sha256 "ca0aa9ad56871659cceae86b2edf08e1755caf15d5c984672b3be5a5dbeb9cf3"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    ENV["OWLBAR_SKIP_SELF_TEST"] = "1"
    ENV["OWLBAR_VERSION"] = version.to_s
    system "bash", "SwiftStats/build.sh"
    prefix.install "SwiftStats/Owlbar.app"
    (bin/"owlbar").write <<~SH
      #!/bin/bash
      # Copies Owlbar.app into /Applications, then starts it.
      set -euo pipefail
      target=/Applications/Owlbar.app
      if [ -e "$target" ] && [ "$(defaults read "$target/Contents/Info" CFBundleIdentifier)" != local.soufiane.owlbar ]; then
        echo "$target is a different app" >&2
        exit 1
      fi
      rm -rf "$target"
      ditto "#{opt_prefix}/Owlbar.app" "$target"
      [ "${1:-}" = "--copy-only" ] && exit 0
      pkill -x Owlbar || true
      sleep 1
      open "$target"
    SH
    chmod 0755, bin/"owlbar"
  end

  def caveats
    "Run owlbar to copy the app to /Applications and start it."
  end

  test do
    plist = "#{prefix}/Owlbar.app/Contents/Info"
    assert_match version.to_s, shell_output("defaults read #{plist} CFBundleShortVersionString")
    assert_match(/\Ahelper-[0-9a-f]{12}\z/, shell_output("#{prefix}/Owlbar.app/Contents/MacOS/OwlbarFan version").strip)
  end
end
