class Kiri < Formula
  desc "Container runtime compatible with the Docker CLI, Compose and buildx"
  homepage "https://runkiri.com/"
  license all_of: ["Apache-2.0", "GPL-2.0-only"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on macos: :sonoma

  on_macos do
    on_arm do
      url "https://github.com/libracoder/kiri/releases/download/v0.3.0/Kiri-0.3.0-arm64.tar.gz"
      sha256 "932badac44bbfa879f0260ccabff5c28314916e2b87ff7d2fab304363ba5a8c1"
    end

    on_intel do
      url "https://github.com/libracoder/kiri/releases/download/v0.3.0/Kiri-0.3.0-x86_64.tar.gz"
      sha256 "8a2455538e93f933b13c192becb74847c94aa9939d8e037cb30f032b3671f7c7"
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
