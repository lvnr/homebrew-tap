class Matenadar < Formula
  desc "Typesetting engine for anything that prints, for people and agents"
  homepage "https://github.com/lvnr/matenadar"
  version "0.4.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.2/matenadar-v0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "79399f88a846fcbbf9d1d5654e20b4d078d2a5cc1d6629de5643b99922d5fd0a"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.2/matenadar-v0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "f8cb4f12ffa72a111b30cf3af82bc2144cda6f646a1043e4a2f069eeab25f692"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.2/matenadar-v0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c6173a5025728af2e32d9bcb93ef4081f5a1afe23aed3ffd6a1688b29d79cb82"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.2/matenadar-v0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06a77059629a8c2231e73ed1b52cc10a0961abcc84e6bc454af09e74c14581ee"
    end
  end

  def install
    bin.install "matenadar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/matenadar --version")
  end
end
