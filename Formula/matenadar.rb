class Matenadar < Formula
  desc "Typesetting engine for anything that prints, for people and agents"
  homepage "https://github.com/lvnr/matenadar"
  version "0.4.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.3/matenadar-v0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "293fc273636adfcdfe4066b694be998b611241953f67fce0619f247bfae46f6a"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.3/matenadar-v0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "e9dd8f7747445346b7c9491b5b283dd49a7700fa016fbd0822119456ab7ab8d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.3/matenadar-v0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4e4de3a08b63124e1b3e2979e84fca19a11c681178c37b73b119848618bfcfb3"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.3/matenadar-v0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bdc8caa6c041b249a3c2ca1f98e872648ba4a81e08da1662817d274daf021ac6"
    end
  end

  def install
    bin.install "matenadar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/matenadar --version")
  end
end
