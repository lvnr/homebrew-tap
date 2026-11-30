class Matenadar < Formula
  desc "Typesetting engine for anything that prints, for people and agents"
  homepage "https://github.com/lvnr/matenadar"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.0/matenadar-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "bc49ae32add8a32f0eced3278ec476cc49508f06418439ebe2dbaf65f4b9a5fe"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.0/matenadar-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "3ec90d33679b2f2352eabd5728fb2d8e684224071f5a55d3bd36a8685c6f9f9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.0/matenadar-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7bebe79fe8997c78b92a4b1dd0aeffc0f391bf524153a9536790e80a3e67ca6a"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.0/matenadar-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b232bce7703649ba1d096147b0af2b0c0a292c7736903ef1a5b81f7755b7668e"
    end
  end

  def install
    bin.install "matenadar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/matenadar --version")
  end
end
