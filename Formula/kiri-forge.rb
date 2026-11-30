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
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.2/kiri-forge-0.1.2-darwin-arm64.tar.gz"
      sha256 "97775fb58f345c7e8fc67ee1431441392e0da2b078d6a68684a28791418087bb"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.2/kiri-forge-0.1.2-darwin-x86_64.tar.gz"
      sha256 "d65f340319e9bbb7df7c59c44ccd95840591757a6fc3a1e665c187ce72e6dcd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.2/kiri-forge-0.1.2-linux-aarch64.tar.gz"
      sha256 "45161d8d78f1a80b333bacc65ef4473d1dde5c6e5a9397e9c0bb6638911df8bf"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.2/kiri-forge-0.1.2-linux-x86_64.tar.gz"
      sha256 "1aa30fd332f39cfe29194ca73015180f9d513393378c5a8f8a54dd912915420f"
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
