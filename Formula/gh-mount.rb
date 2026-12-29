class GhMount < Formula
  desc "Mount GitHub repositories on macOS as a local read-only filesystem without cloning"
  homepage "https://gh-mount.crisemcr.workers.dev"
  version "0.1.0"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/cristicretu/gh-mount/releases/download/v0.1.0/gh-mount-v0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "3053933fc421cf183bd4590858292149ea836dd85d0e5cc73dfa7bec9e9086f9"
  end

  on_intel do
    url "https://github.com/cristicretu/gh-mount/releases/download/v0.1.0/gh-mount-v0.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "bfc0c20ec2de5234ef5e2ca5780809f97f4e1299cdad9cfdd37d0a8049041050"
  end

  def install
    bin.install "gh-mount"
  end

  test do
    assert_match "Mount GitHub repositories", shell_output("#{bin}/gh-mount --help")
  end
end
