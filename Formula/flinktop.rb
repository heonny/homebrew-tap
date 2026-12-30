class Flinktop < Formula
  desc "Terminal monitor for Apache Flink clusters over the REST API"
  homepage "https://github.com/heonny/flinktop"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/heonny/flinktop/releases/download/v0.15.0/flinktop-v0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "9d8698481f6b5ffca99f396bdbe3674572662e014842c061a4a3b02f288f0653"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heonny/flinktop/releases/download/v0.15.0/flinktop-v0.15.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2c82fa074e338880f3121deb7f66c5bdeb6649932cc78ce03a829dc0b317f951"
    end
    on_intel do
      url "https://github.com/heonny/flinktop/releases/download/v0.15.0/flinktop-v0.15.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c28817cf4407d3c6d2d172525b6e6b403b90ef25c82a31b355c6a54b1f118154"
    end
  end

  def install
    bin.install "flinktop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flinktop --version")
  end
end
