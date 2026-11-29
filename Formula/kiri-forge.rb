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
      sha256 "bd4e823d1110c5b1019295d7cd46ee9c94167abe0b75c26df4b28bc4f769704f"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.0/kiri-forge-0.1.0-darwin-x86_64.tar.gz"
      sha256 "e2249b10680be719a33703d002a6536f51c513774f70b35f422ff6ee6c000e37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.0/kiri-forge-0.1.0-linux-aarch64.tar.gz"
      sha256 "79c7274d9bfd6fa0ef9cc78c058e544f73f4ccca36a057797d7788fceb5d96cd"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.0/kiri-forge-0.1.0-linux-x86_64.tar.gz"
      sha256 "d5847a41470340eb9c2039b8e708f67a7a13210beb56e0d796ce3d0df3daafb8"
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
