class Flinktop < Formula
  desc "Terminal monitor for Apache Flink clusters over the REST API"
  homepage "https://github.com/heonny/flinktop"
  url "https://github.com/heonny/flinktop/archive/refs/tags/v0.15.0.tar.gz"
  sha256 "1cad89c70bebbc0061ae877090c459b1e53350497ae6c7500ae75c143f723711"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flinktop --version")
  end
end
