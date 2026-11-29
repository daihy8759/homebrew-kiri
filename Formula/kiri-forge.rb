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
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.1/kiri-forge-0.1.1-darwin-arm64.tar.gz"
      sha256 "4adf4d9d83c18d215920472f382714bd8b70d7d98c65431609eb92343ce8f89d"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.1/kiri-forge-0.1.1-darwin-x86_64.tar.gz"
      sha256 "a86c30b349ca3e3be6fed2bcbf4f95a0cc464cf5372b0772a74e4b9858a85925"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.1/kiri-forge-0.1.1-linux-aarch64.tar.gz"
      sha256 "93c9314e678a431f8c911bfcdd9fd6ad143089292e3d2357b6136debb472bfa9"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.1/kiri-forge-0.1.1-linux-x86_64.tar.gz"
      sha256 "b8da0457c4dc5a3d794327e71e8974d0600aa0e225f66ed68c28dc590dbf7ae7"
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
