class Kiri < Formula
  desc "Container runtime compatible with the Docker CLI, Compose and buildx"
  homepage "https://runkiri.com/"
  license all_of: ["Apache-2.0", "GPL-2.0-only"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on macos: :monterey

  on_macos do
    on_arm do
      url "https://github.com/libracoder/kiri/releases/download/v0.3.3/Kiri-0.3.3-arm64.tar.gz"
      sha256 "530e0c8e2eddbf4335255670c40f1fc89de0f98e3d9946b86132f22a022a9500"
    end

    on_intel do
      url "https://github.com/libracoder/kiri/releases/download/v0.3.3/Kiri-0.3.3-x86_64.tar.gz"
      sha256 "074ca7bf243f07fbe901bc4d16969898cca4f2aa8b0796b30f27c887bdbee23a"
    end
  end

  conflicts_with because: "both install Kiri and manage the Kiri engine", cask: "kiri"

  def install
    (libexec/"Kiri.app").install "Contents"
    bin.install_symlink libexec/"Kiri.app/Contents/MacOS/kiri"
  end

  service do
    run [opt_bin/"kiri", "daemon"]
    keep_alive true
    log_path var/"log/kiri.log"
    error_log_path var/"log/kiri.log"
  end

  def caveats
    <<~EOS
      Start the Kiri engine in the background and set up the `kiri` Docker context:
        brew services start kiri
        kiri setup --use --no-agent

      Before uninstalling, run `kiri setup --uninstall` to remove Kiri's Docker
      context, CLI links and shell profile configuration.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiri --version")
  end
end
