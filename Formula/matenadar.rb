class Matenadar < Formula
  desc "Typesetting engine for anything that prints, for people and agents"
  homepage "https://github.com/lvnr/matenadar"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.5.0/matenadar-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "ee1872526ada807b33b6634d032f1c0aa6fa6db9b95e492b380164275aabbd6e"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.5.0/matenadar-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "723a669a7d2f0808be68e61068482ea7d3c7f1bb15e554a379a15c60e99f1977"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.5.0/matenadar-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e807fb02d0704ec2449ff93d306748a0a34aacef9f2984eeb6bafd57054f71de"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.5.0/matenadar-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc58b031a03d2ab6e6b3833a32fdcb9247448db557473b215de3bc6ecb0bb803"
    end
  end

  def install
    bin.install "matenadar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/matenadar --version")
  end
end
