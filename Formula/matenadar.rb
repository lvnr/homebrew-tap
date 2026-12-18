class Matenadar < Formula
  desc "Typesetting engine for anything that prints, for people and agents"
  homepage "https://github.com/lvnr/matenadar"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.6.0/matenadar-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "e02d0a7be3ecee37a0cab84c0af4e624897019397c14645c701ccf88f1d771a7"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.6.0/matenadar-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "295c5a50d7fd2b83eb070bf20a12c7e5879ab5a5c9b7c2f761aece2d085143af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.6.0/matenadar-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c6a258ba226e7961e36841fc6d5a93eb52aef1452bfc257632f2dc0d6dfc7a03"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.6.0/matenadar-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c38aa8e11d2e8c0ac1b80ae16e2417cdc656d7511e32e1000e337c876340293"
    end
  end

  def install
    bin.install "matenadar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/matenadar --version")
  end
end
