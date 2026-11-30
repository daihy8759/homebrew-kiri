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
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.3/kiri-forge-0.1.3-darwin-arm64.tar.gz"
      sha256 "7598692ddd2e82d75f626cc32fb2059a344159cc43eeeae1fb2305918e1f3ca1"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.3/kiri-forge-0.1.3-darwin-x86_64.tar.gz"
      sha256 "129a29f310356004d888db35a0550114a8911d82209fca221cc6edf20bec78d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.3/kiri-forge-0.1.3-linux-aarch64.tar.gz"
      sha256 "b7609d3967cfd4340dab016ee628acf3bec67148f28351d3076b0d6f2beb0eea"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.3/kiri-forge-0.1.3-linux-x86_64.tar.gz"
      sha256 "6082b178172b77675715be4685f14f0d514229a1fc05843bed02e5ed3cd508c4"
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
