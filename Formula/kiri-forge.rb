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
      sha256 "d8bd12ad8efa913c5cd058a48cc2b273b49e1602e58b2b05aa6ac7f781fd9c94"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.0/kiri-forge-0.1.0-darwin-x86_64.tar.gz"
      sha256 "f66251c9afee2067d6a17b0c1895d059d478356d6e99ebe6876f94417d6e9e59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.0/kiri-forge-0.1.0-linux-aarch64.tar.gz"
      sha256 "90e77f671566ad8737f4d5195bd38469145befb837009268d8b95a0fbd2c10cf"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.0/kiri-forge-0.1.0-linux-x86_64.tar.gz"
      sha256 "7874f2d3ef8bd0caf42c553f899313f73a13792bd6fe8cee86cdeda424bf308e"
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
