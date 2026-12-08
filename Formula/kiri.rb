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
      url "https://github.com/libracoder/kiri/releases/download/v0.3.2/Kiri-0.3.2-arm64.tar.gz"
      sha256 "20482390730397c4a848584606de2eae8eca95fd894bb5edfe913b0f95d39b57"
    end

    on_intel do
      url "https://github.com/libracoder/kiri/releases/download/v0.3.2/Kiri-0.3.2-x86_64.tar.gz"
      sha256 "0cfb011c305ee078d980a0e50f9f26587be3ddb639f6025770f13377a4fdccb1"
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
