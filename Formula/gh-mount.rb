class GhMount < Formula
  desc "Mount GitHub repositories on macOS and Linux as a local read-only filesystem without cloning"
  homepage "https://gh-mount.crisemcr.workers.dev"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cristicretu/gh-mount/releases/download/v0.1.3/gh-mount-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "b79932009d81041593dd4ad081d51112539cf1ccee924738eb98429d954d904c"
    end

    on_intel do
      url "https://github.com/cristicretu/gh-mount/releases/download/v0.1.3/gh-mount-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "cb5d0c6027cc00875cd4deb8fe7a4feae1a0b6f7dd001f345f9d81b8ee7bcf38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cristicretu/gh-mount/releases/download/v0.1.3/gh-mount-v0.1.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1e24140a6746ac061567e57cf08a08d9254811f475c46d9bd7caeeb1db68d16b"
    end

    on_intel do
      url "https://github.com/cristicretu/gh-mount/releases/download/v0.1.3/gh-mount-v0.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9a7a235b2ea579fec0b15e274cd78d5cfef4a5eaf0971e9ef41ef9cc3dd26c93"
    end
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
