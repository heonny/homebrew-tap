class Flinktop < Formula
  desc "Terminal monitor for Apache Flink clusters over the REST API"
  homepage "https://github.com/heonny/flinktop"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/heonny/flinktop/releases/download/v0.16.0/flinktop-v0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "bcb8830916a4d6de38e2fc2cc0f30ce2ecedaa99331604d96722ca59139ca2f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/heonny/flinktop/releases/download/v0.16.0/flinktop-v0.16.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d74d2bcb6021fe615ec9ecb50046655f36c8d66bdfede7f90634a7db3a4b9da7"
    end
    on_intel do
      url "https://github.com/heonny/flinktop/releases/download/v0.16.0/flinktop-v0.16.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3b1d3cd0fb79f2e3530579eef119dc7ac0fb226b2064797e8b04ddad3dad03cd"
    end
  end

  def install
    bin.install "flinktop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flinktop --version")
  end
end
