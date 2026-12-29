class GhMount < Formula
  desc "Mount GitHub repositories on macOS and Linux as a local read-only filesystem without cloning"
  homepage "https://gh-mount.crisemcr.workers.dev"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cristicretu/gh-mount/releases/download/v0.1.2/gh-mount-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "bc227e71a62c92b35a26678759629fc7404dd91fedee7996e9bf72cbdfed9501"
    end

    on_intel do
      url "https://github.com/cristicretu/gh-mount/releases/download/v0.1.2/gh-mount-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "91fe5fe338ab66e4376bb6bde85243c46629557edac0c1f88637b025a951237f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cristicretu/gh-mount/releases/download/v0.1.2/gh-mount-v0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ce1d902a882ea6e877489868b7acd592fa8c35f9635039b26fc2e68f30142d69"
    end

    on_intel do
      url "https://github.com/cristicretu/gh-mount/releases/download/v0.1.2/gh-mount-v0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d90a4529cd471fb803939dcff2f0abd9b8c991564ace3aea2ba2ee5541ff1fa6"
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
