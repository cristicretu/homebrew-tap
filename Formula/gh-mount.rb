class GhMount < Formula
  desc "Mount GitHub repositories on macOS as a local read-only filesystem without cloning"
  homepage "https://gh-mount.crisemcr.workers.dev"
  version "0.1.1"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/cristicretu/gh-mount/releases/download/v0.1.1/gh-mount-v0.1.1-aarch64-apple-darwin.tar.gz"
    sha256 "fdcd1582426ad911ce69149cc416afb58be4b93bf4b8da8095e5462314885b08"
  end

  on_intel do
    url "https://github.com/cristicretu/gh-mount/releases/download/v0.1.1/gh-mount-v0.1.1-x86_64-apple-darwin.tar.gz"
    sha256 "3f42f530495ebaf39eec889d84163e96162569ba8dcc3880c3d6dc21959543ef"
  end

  def install
    bin.install "gh-mount"
  end

  service do
    run [opt_bin/"gh-mount", "~/gh"]
    keep_alive true
    working_dir Dir.home
    log_path var/"log/gh-mount.log"
    error_log_path var/"log/gh-mount.log"
    environment_variables PATH: std_service_path_env
  end

  test do
    assert_match "Mount GitHub repositories", shell_output("#{bin}/gh-mount --help")
  end
end
