class KiriForge < Formula
  desc "Container image builder for Dockerfiles, with no daemon"
  homepage "https://runkiri.com/forge/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.0/kiri-forge-0.1.0-darwin-arm64.tar.gz"
      sha256 "9c49406e50d3716a4568747175b799f76fc490756d2ecf97009a44d8aeb3db19"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.0/kiri-forge-0.1.0-darwin-x86_64.tar.gz"
      sha256 "24a18a64f57470004d54014d4e4563e44dc75232bcb5ff039eb9d3c1c0ce1b0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.0/kiri-forge-0.1.0-linux-aarch64.tar.gz"
      sha256 "68d24c36274eb5bcd80974b6b8280290c5dfbbf148fe7c753a65be873596a67f"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.0/kiri-forge-0.1.0-linux-x86_64.tar.gz"
      sha256 "9a3e791b28f0ee967f54fd3af965efa7908c0bcb95e69675520a0a50a8fc51ff"
    end
  end

  def install
    bin.install "kiri-forge"
    # `kfg` is the command people type. A release that does not hold it yet
    # gets it as a link to `kiri-forge`, which is the same program.
    if File.exist?("kfg")
      bin.install "kfg"
    else
      bin.install_symlink "kiri-forge" => "kfg"
    end
  end

  def caveats
    <<~EOS
      The command is `kfg`. `kiri-forge` is the same program under its long name.
      On macOS, a Dockerfile with a RUN step needs a Linux engine: Kiri, or Docker.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kfg --version")
    assert_match version.to_s, shell_output("#{bin}/kiri-forge --version")
  end
end
